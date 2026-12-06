import * as dotenv from 'dotenv';
dotenv.config();
import { onCall, HttpsError, CallableRequest } from "firebase-functions/v2/https";
import * as logger from "firebase-functions/logger";
import * as admin from "firebase-admin";
import { GoogleGenerativeAI } from "@google/generative-ai";
import { onSchedule } from "firebase-functions/v2/scheduler";
import { onDocumentCreated } from "firebase-functions/v2/firestore";
import { getMessaging } from "firebase-admin/messaging";

// Initialize Firebase Admin
admin.initializeApp();
const firestore = admin.firestore();

// --- Define Interfaces for Data Payloads ---
interface FindGameData {
  topicId: string;
  languageStrength: string;
  language: string;
  groupId: string;
}

interface TranslateMessageData {
  groupId: string;
  originalText: string;
}

interface TranslateToNativeData {
  textToTranslate: string;
  nativeLanguage: string;
}

interface ValidateTranslationData {
  transcribedText: string;
  targetText: string;
}

interface GenerateTopicContentData {
  topicId: string;
  topicName: string;
  language: string;
  nativeLanguage: string;
  languageStrength: string;
}

interface AiGeneratedContent {
  quiz_questions: Array<{
    questionText: string;
    options: string[];
    correctAnswer: string;
    transliterateCorrectAnswer: string;
  }>;
  notification_prompts: string[];
}

interface InvitePlayerData {
  targetPlayerId: string;
  topicId: string;
  languageStrength: string;
  language: string;
  groupId: string;
}

interface RespondToInviteData {
  inviterId: string;
  response: 'accepted' | 'declined';
}

/**
 * 1. Translates a message using Gemini AI.
 */
export const translateMessage = onCall(
  {
    region: 'europe-west2',
  },
  async (request: CallableRequest<TranslateMessageData>) => {
    if (!request.auth) {
      throw new HttpsError("unauthenticated", "You must be logged in.");
    }

    const { groupId, originalText } = request.data;

    if (!groupId || typeof originalText !== 'string') {
      throw new HttpsError("invalid-argument", "Missing groupId or originalText.");
    }

    const apiKey = process.env.GEMINI_KEY;
    if (!apiKey) {
      logger.error("translateMessage: GEMINI_KEY is not set.");
      throw new HttpsError("failed-precondition", "AI service is not configured.");
    }

    try {
      const groupDoc = await firestore.collection("groups").doc(groupId).get();
      const groupLanguage = groupDoc.data()?.currentLanguage || "Spanish";

      const genAI = new GoogleGenerativeAI(apiKey);
      const model = genAI.getGenerativeModel({ model: "gemini-2.5-flash" });

      const prompt = `Translate the following text to ${groupLanguage}: "${originalText}".
      Output ONLY the translation. No explanations.
      IMPORTANT: Keep words starting with '@' (mentions) exactly as they are.`;

      const result = await model.generateContent(prompt);
      const response = await result.response;
      const translatedText = response.text()?.trim() || originalText;

      return { translatedText };

    } catch (error: any) {
      logger.error("Error in translateMessage:", error);
      if (error instanceof HttpsError) throw error;
      throw new HttpsError("internal", `Translation failed: ${error?.message || "Unknown error"}`);
    }
  }
);

/**
 * 2. Automated translation when a message is created.
 */
export const translateMessageOnSend = onDocumentCreated(
  {
    document: "groups/{groupId}/messages/{messageId}",
    region: "europe-west2",
  },
  async (event) => {
    const snapshot = event.data;
    if (!snapshot) return;

    const message = snapshot.data();
    const groupId = event.params.groupId;

    if (!message?.originalText) return;

    const apiKey = process.env.GEMINI_KEY;
    if (!apiKey) {
      logger.error("translateMessageOnSend: GEMINI_KEY not set.");
      return snapshot.ref.update({ translatedText: message.originalText });
    }

    try {
      const groupDoc = await firestore.collection("groups").doc(groupId).get();
      const groupLanguage = groupDoc.data()?.currentLanguage || "Spanish";

      const genAI = new GoogleGenerativeAI(apiKey);
      const model = genAI.getGenerativeModel({ model: "gemini-2.5-flash" });

      const prompt = `Translate the following text to ${groupLanguage}: "${message.originalText}".
      Only output the translation. No explanations.
      IMPORTANT: Keep words starting with '@' (mentions) exactly as they are.`;

      const result = await model.generateContent(prompt);
      const response = await result.response;
      const translatedText = response.text()?.trim();

      if (!translatedText) {
        return snapshot.ref.update({ translatedText: message.originalText });
      }

      return snapshot.ref.update({ translatedText });

    } catch (error: any) {
      logger.error("Error in translateMessageOnSend:", error);
      return snapshot.ref.update({ translatedText: message.originalText });
    }
  }
);

/**
 * 3. Translates text to the user's native language.
 */
export const translateToNative = onCall(
  {
    region: 'europe-west2',
  },
  async (request: CallableRequest<TranslateToNativeData>) => {
    if (!request.auth) {
      throw new HttpsError("unauthenticated", "You must be logged in.");
    }

    const { textToTranslate, nativeLanguage } = request.data;

    if (!textToTranslate || typeof textToTranslate !== 'string') {
      throw new HttpsError("invalid-argument", "The 'textToTranslate' must be a non-empty string.");
    }
    if (!nativeLanguage || typeof nativeLanguage !== 'string') {
      throw new HttpsError("invalid-argument", "The 'nativeLanguage' must be a non-empty string.");
    }

    const apiKey = process.env.GEMINI_KEY;
    if (!apiKey) {
      logger.error("translateToNative: GEMINI_KEY is not set.");
      throw new HttpsError("failed-precondition", "Translation service is not configured.");
    }

    try {
      const genAI = new GoogleGenerativeAI(apiKey);
      const model = genAI.getGenerativeModel({ model: "gemini-2.5-flash" });

      // Use a more descriptive prompt with the language code
      const prompt = `Translate the following text to the language with ISO code "${nativeLanguage}": "${textToTranslate}".
      Output ONLY the direct translation. No explanations, no conversation.
      IMPORTANT: If the text is already in that language, return it exactly.
      Keep words starting with '@' (mentions) exactly as they are.`;

      const result = await model.generateContent(prompt);
      const response = await result.response;
      const translatedText = response.text();

      if (!translatedText) {
        logger.error("AI translation returned empty result.");
        throw new HttpsError("internal", "AI translation failed to return text.");
      }

      return { translatedText: translatedText.trim() };

    } catch (error: any) {
      logger.error("Error in translateToNative:", error);

      // Provide more specific error info if it's from the Gemini SDK
      const errorMessage = error?.message || "Unknown error";
      if (errorMessage.includes("safety") || errorMessage.includes("blocked")) {
         return { translatedText: textToTranslate }; // Fallback to original if blocked by safety
      }

      if (error instanceof HttpsError) throw error;
      throw new HttpsError("internal", `Translation failed: ${errorMessage}`);
    }
  }
);

/**
 * 4. Validates spoken translation for the voice game.
 */
export const validateTranslation = onCall(
  {
    region: 'europe-west2',
  },
  async (request: CallableRequest<ValidateTranslationData>) => {
    if (!request.auth) {
      throw new HttpsError("unauthenticated", "You must be logged in to play.");
    }

    const { transcribedText, targetText } = request.data;

    if (!transcribedText || typeof transcribedText !== 'string' ||
        !targetText || typeof targetText !== 'string') {
      throw new HttpsError("invalid-argument", "Missing text fields (transcribedText, targetText).");
    }

    const apiKey = process.env.GEMINI_KEY;
    if (!apiKey) {
      logger.error("validateTranslation: GEMINI_KEY is not set.");
      throw new HttpsError("failed-precondition", "AI service is not configured.");
    }

    try {
      const genAI = new GoogleGenerativeAI(apiKey);
      const model = genAI.getGenerativeModel({ model: "gemini-2.5-flash" });

      const prompt = `You are a language evaluator.
      Target translation: "${targetText}"
      User said: "${transcribedText}"
      Is the user's response a correct translation or a close phonetic match?
      Answer with ONLY "true" or "false".`;

      const result = await model.generateContent(prompt);
      const response = await result.response;
      const aiResponse = response.text()?.trim().toLowerCase();

      return { isCorrect: aiResponse === "true" };

    } catch (error: any) {
      logger.error("Error in validateTranslation:", error);
      if (error instanceof HttpsError) throw error;
      throw new HttpsError("internal", `Validation failed: ${error?.message || "Unknown error"}`);
    }
  }
);

/**
 * 5. Finds a game match in the pool.
 */
export const findGame = onCall(
  {
    region: 'europe-west2',
  },
  async (request: CallableRequest<FindGameData>) => {
    if (!request.auth) {
      throw new HttpsError("unauthenticated", "You must be logged in.");
    }
    const userId = request.auth.uid;
    const { topicId, languageStrength, language, groupId } = request.data;

    if (!topicId || !languageStrength || !language || !groupId) {
      throw new HttpsError("invalid-argument", "Missing match parameters.");
    }

    try {
      const poolRef = firestore.collection("matchmakingPool").doc(userId);
      const poolSnap = await poolRef.get();

      // 🛡️ Safety: If user is already invited or matched, don't overwrite with 'waiting'
      if (topicId === 'initial_registration' && poolSnap.exists) {
        const currentStatus = poolSnap.data()?.status;
        if (currentStatus === 'invited' || currentStatus === 'matched') {
          return { status: currentStatus, matchmakingId: userId, skipped: true };
        }
      }

      const userDoc = await firestore.collection("users").doc(userId).get();
      const userData = userDoc.data()!;

      const playerInfo = {
        uid: userId,
        displayName: userData.displayName || "Anonymous",
        photoURL: userData.profilePictureUrl || null,
        languageStrength: languageStrength,
        location: userData.location || null, // ** INCLUDE LOCATION **
      };

      await firestore.collection("matchmakingPool").doc(userId).set({
        playerId: userId,
        topicId: topicId,
        languageStrength: languageStrength,
        language: language,
        groupId: groupId,
        status: "waiting",
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        playerInfo: playerInfo,
      }, { merge: true });

      return { status: "waiting", matchmakingId: userId };

    } catch (error) {
      logger.error("Error in findGame:", error);
      throw new HttpsError("internal", "Failed to enter matchmaking.");
    }
  }
);

/**
 * 6. Invites a specific player for a match.
 */
export const invitePlayer = onCall(
  { region: 'europe-west2' },
  async (request: CallableRequest<InvitePlayerData>) => {
    if (!request.auth) throw new HttpsError("unauthenticated", "Auth required.");

    const { targetPlayerId, topicId, languageStrength, language, groupId } = request.data;
    if (!targetPlayerId || !topicId || !languageStrength || !language) {
      throw new HttpsError("invalid-argument", "Missing invitation details.");
    }

    const inviterId = request.auth.uid;

    try {
      const [targetUserDoc, inviterDoc, topicDoc] = await Promise.all([
        firestore.collection("users").doc(targetPlayerId).get(),
        firestore.collection("users").doc(inviterId).get(),
        firestore.collection("learning_topics").doc(topicId).get()
      ]);

      const inviterName = inviterDoc.data()?.displayName || "Someone";
      const topicTitle = topicDoc.data()?.title || "Voice Match";

      await firestore.collection("matchmakingPool").doc(targetPlayerId).set({
        status: "invited",
        inviterId: inviterId,
        topicId: topicId,
        topicTitle: topicTitle,
        languageStrength: languageStrength,
        language: language,
        inviterGroupId: groupId || "",
        inviterInfo: { uid: inviterId, displayName: inviterName },
        playerInfo: {
          uid: targetPlayerId,
          displayName: targetUserDoc.data()?.displayName || "Player",
          photoURL: targetUserDoc.data()?.profilePictureUrl || "",
          location: targetUserDoc.data()?.location || null, // ** INCLUDE LOCATION **
        }
      }, { merge: true });

      const targetFcmToken = targetUserDoc.data()?.fcmToken;
      const body = `${inviterName} challenged you to a ${languageStrength} ${language} match on "${topicTitle}"!`;

      // Persistent Notification
      const notificationPromise = firestore.collection("users").doc(targetPlayerId).collection("notifications").add({
        userId: targetPlayerId,
        type: "match_invite",
        message: body,
        referenceId: groupId || "",
        inviterId, topicId, language, languageStrength,
        isRead: false,
        timestamp: admin.firestore.FieldValue.serverTimestamp(),
      });

      // FCM Notification
      let fcmPromise: Promise<any> = Promise.resolve();
      if (targetFcmToken) {
        fcmPromise = admin.messaging().send({
          notification: { title: "🎮 New Match Challenge!", body },
          data: { type: "match_invite", inviterId, inviterName, topicId, topicTitle, languageStrength, language, groupId: groupId || "" },
          token: targetFcmToken,
        }).catch((err) => {
          logger.warn(`FCM send failed for token ${targetFcmToken}:`, err);
        });
      }

      await Promise.all([notificationPromise, fcmPromise]);
      return { success: true };
    } catch (e: any) {
      logger.error("Error in invitePlayer:", e);
      throw new HttpsError("internal", "Failed to send invite.");
    }
  }
);

/**
 * 7. Responds to a match invite.
 */
export const respondToInvite = onCall(
  { region: 'europe-west2' },
  async (request: CallableRequest<RespondToInviteData>) => {
    if (!request.auth) throw new HttpsError("unauthenticated", "Auth required.");

    const { inviterId, response } = request.data;
    const userId = request.auth.uid;

    const userPoolRef = firestore.collection("matchmakingPool").doc(userId);
    const inviterPoolRef = firestore.collection("matchmakingPool").doc(inviterId);

    try {
      if (response === 'declined') {
        const batch = firestore.batch();
        batch.update(userPoolRef, { status: "waiting", inviterId: admin.firestore.FieldValue.delete() });
        batch.update(inviterPoolRef, { status: "declined" });
        await batch.commit();
        return { success: true };
      }

      const [userDoc, inviterDoc] = await Promise.all([userPoolRef.get(), inviterPoolRef.get()]);
      if (!userDoc.exists || !inviterDoc.exists) throw new HttpsError("not-found", "Match records missing.");

      const gameSessionRef = firestore.collection("games").doc();
      const gameData = {
        players: [inviterDoc.data()?.playerInfo, userDoc.data()?.playerInfo],
        topicId: userDoc.data()?.topicId,
        currentLanguage: userDoc.data()?.language, // ** INCLUDE LANGUAGE **
        languageStrength: userDoc.data()?.languageStrength,
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        status: "starting",
        scores: { [inviterId]: 0, [userId]: 0 },
      };

      const batch = firestore.batch();
      batch.set(gameSessionRef, gameData);
      batch.update(userPoolRef, { status: "matched", gameSessionId: gameSessionRef.id });
      batch.update(inviterPoolRef, { status: "matched", gameSessionId: gameSessionRef.id });

      await batch.commit();
      return { success: true, gameSessionId: gameSessionRef.id };
    } catch (e) {
      logger.error("Error in respondToInvite:", e);
      throw new HttpsError("internal", "Failed to respond.");
    }
  }
);

/**
 * 8. Retracts a sent invitation.
 */
export const retractMatchInvite = onCall(
  { region: 'europe-west2' },
  async (request: CallableRequest<{ targetPlayerId: string }>) => {
    if (!request.auth) throw new HttpsError("unauthenticated", "Auth required.");
    const { targetPlayerId } = request.data;
    if (!targetPlayerId) throw new HttpsError("invalid-argument", "Missing targetPlayerId.");

    const inviterId = request.auth.uid;
    const targetPoolRef = firestore.collection("matchmakingPool").doc(targetPlayerId);

    try {
      const targetDoc = await targetPoolRef.get();
      if (targetDoc.exists && targetDoc.data()?.inviterId === inviterId) {
        await targetPoolRef.update({
          status: "waiting",
          inviterId: admin.firestore.FieldValue.delete(),
        });
      }
      return { success: true };
    } catch (e) {
      logger.error("Error retracting match invite:", e);
      throw new HttpsError("internal", "Retraction failed.");
    }
  }
);

/**
 * 9. Cancels matchmaking search.
 */
export const cancelMatchmaking = onCall(
  { region: 'europe-west2' },
  async (request) => {
    if (!request.auth) throw new HttpsError("unauthenticated", "Auth required.");
    const { matchmakingId } = request.data;
    if (!matchmakingId) throw new HttpsError("invalid-argument", "Missing matchmakingId.");

    try {
      const matchmakingRef = firestore.collection("matchmakingPool").doc(matchmakingId);
      const doc = await matchmakingRef.get();

      if (doc.exists && doc.data()?.playerId === request.auth.uid) {
        await matchmakingRef.delete();
      }
      return { success: true };
    } catch (error) {
      throw new HttpsError("internal", "Cancel failed.");
    }
  }
);

/**
 * 9. Daily notification scheduler.
 */
export const sendDailyNotifications = onSchedule(
  {
    schedule: "every day 07:00",
    timeZone: "Africa/Lagos",
    region: "europe-west2",
    timeoutSeconds: 540,
  },
  async (event) => {
    const apiKey = process.env.GEMINI_KEY;
    if (!apiKey) {
      logger.error("sendDailyNotifications: GEMINI_KEY not set.");
      return;
    }

    const genAI = new GoogleGenerativeAI(apiKey);
    const model = genAI.getGenerativeModel({ model: "gemini-2.5-flash" }); // Using a more stable model name

    try {
      const usersSnapshot = await firestore.collection("users").get();
      logger.info(`Processing daily notifications for ${usersSnapshot.size} users.`);

      const promptCache: Map<string, any> = new Map();
      const now = new Date();
      const dayOfYear = Math.floor((now.getTime() - new Date(now.getFullYear(), 0, 0).getTime()) / 86400000);

      for (const userDoc of usersSnapshot.docs) {
        const user = userDoc.data();
        const uid = userDoc.id;

        // Eligibility: Enabled, Token exists, has active topics, has learning languages
        if (user.isDailyReminderEnabled === false ||
            !user.fcmToken ||
            !user.activeGroupTopics || user.activeGroupTopics.length === 0 ||
            !user.learningLanguages || user.learningLanguages.length === 0) {
          continue;
        }

        try {
          // 1. ROTATE TOPICS: Pick a topic based on the day of the year to ensure variety
          const topicIndex = dayOfYear % user.activeGroupTopics.length;
          const topicId = user.activeGroupTopics[topicIndex];

          // 2. ROTATE LANGUAGES: Similarly rotate if they learn multiple
          const langIndex = dayOfYear % user.learningLanguages.length;
          const targetLanguage = user.learningLanguages[langIndex];

          const strength = user.languageStrength || "beginner";
          const deviceLanguage = user.deviceLanguage || "English";

          const cacheKey = `${topicId}_${targetLanguage}_${deviceLanguage}`;
          let dailyPrompts = promptCache.get(cacheKey);

          if (!dailyPrompts) {
            const topicSnap = await firestore.collection("learning_topics").doc(topicId).get();
            if (!topicSnap.exists) {
              logger.warn(`Topic ${topicId} not found for user ${uid}`);
              continue;
            }
            const topicData = topicSnap.data() || {};
            const topicTitle = topicData.title || "Language Practice";
            const existingPrompts = topicData.dailyPrompts?.[`${targetLanguage}_${deviceLanguage}`];

            // Check if existing prompt in Firestore is from today
            if (existingPrompts && existingPrompts.lastUpdated) {
              const lastUpdate = existingPrompts.lastUpdated.toDate();
              if (lastUpdate.toDateString() === now.toDateString()) {
                dailyPrompts = existingPrompts;
                promptCache.set(cacheKey, dailyPrompts);
              }
            }

            if (!dailyPrompts) {
              let avoidInstruction = "";
              if (existingPrompts) {
                avoidInstruction = `IMPORTANT: Do NOT repeat these previously used phrases: "${existingPrompts.beginner}", "${existingPrompts.intermediate}", or "${existingPrompts.pro}".`;
              }

              // 3. IMPROVED PROMPT: Added "Current Day" context and strict uniqueness requirement
              const aiPrompt = `You are an expert language teacher. For the language learning topic "${topicTitle}", create a unique and fresh daily practice lesson in ${targetLanguage}.
              Current Date: ${now.toDateString()} (Random Seed: ${Math.random()}).
              The user's native/device language is "${deviceLanguage}". Please provide all instructional text and English-equivalent phrases in this language (${deviceLanguage}).
              ${avoidInstruction}

              Return a JSON object with keys "beginner", "intermediate", and "pro".
              For each level, provide a unique, non-repetitive short common word or phrase in ${targetLanguage}, its translation in ${deviceLanguage}, and a typical conversational response in ${targetLanguage}.

              UNiQUENESS RULE: Avoid extremely basic phrases like "Hello", "Thank you", or "How are you" unless the topic is 'Greetings'. Focus on the specific nuances and vocabulary of "${topicTitle}".

              Format the value EXACTLY as: "How to say '[in ${deviceLanguage} Phrase]' in ${targetLanguage} (transliteration) is '[Translation in ${deviceLanguage}]'.]'. Response: '[Response in ${targetLanguage}]' (transliteration) (translation in ${deviceLanguage})"
              But translate the "How to say... in... is... Response:" part into ${deviceLanguage}.

              Example for Spanish (Topic: Food, Native: French): {"beginner": "Comment dire 'J'ai faim' en Espagnol est 'Tengo hambre' (ten-go am-bre). Réponse: '¡Yo también! Vamos a comer' (yo tam-byen! va-mos a ko-mer) (Moi aussi ! Allons manger)"}`;

              const result = await model.generateContent(aiPrompt);
              const response = await result.response;
              const text = response.text().trim();

              const jsonMatch = text.match(/\{[\s\S]*\}/);
              if (jsonMatch) {
                dailyPrompts = JSON.parse(jsonMatch[0]);
                promptCache.set(cacheKey, dailyPrompts);

                // Persist in topic doc (using a nested field for language to avoid collisions)
                await topicSnap.ref.set({
                  dailyPrompts: {
                    [`${targetLanguage}_${deviceLanguage}`]: {
                      ...dailyPrompts,
                      lastUpdated: admin.firestore.FieldValue.serverTimestamp()
                    }
                  }
                }, { merge: true });
              } else {
                throw new Error("AI failed to return valid JSON");
              }
            }
          }

          if (dailyPrompts && dailyPrompts[strength]) {
            const body = dailyPrompts[strength];
            const topicSnap = await firestore.collection("learning_topics").doc(topicId).get();
            const title = `💡 Daily ${topicSnap.data()?.title || "Language"} Practice`;

            await admin.messaging().send({
              notification: { title, body },
              data: { type: "promo", topicId },
              token: user.fcmToken,
            });

            await firestore.collection("users").doc(uid).collection("notifications").add({
              userId: uid,
              type: "promo",
              message: body,
              referenceId: topicId,
              isRead: false,
              timestamp: admin.firestore.FieldValue.serverTimestamp(),
            });

            logger.info(`Daily notification sent to user ${uid} for ${targetLanguage} (${strength})`);
          }

        } catch (err: any) {
          logger.error(`Error processing user ${uid}:`, err);
        }
      }
    } catch (error: any) {
      logger.error("Global error in sendDailyNotifications:", error);
    }
  }
);


/**
 * 10. Deactivates user account.
 */
export const deactivateUserAccount = onCall(
  { region: 'europe-west2' },
  async (request) => {
    if (!request.auth) throw new HttpsError("unauthenticated", "Auth required.");
    const uid = request.auth.uid;

    try {
      await admin.auth().updateUser(uid, { disabled: true });
      await firestore.collection("users").doc(uid).update({
        displayName: "Deactivated User",
        email: `deactivated_${uid}@lingualeap.app`,
        profilePictureUrl: admin.firestore.FieldValue.delete(),
        fcmToken: admin.firestore.FieldValue.delete(),
        isDeactivated: true,
        deactivatedAt: admin.firestore.FieldValue.serverTimestamp(),
      });
      return { success: true };
    } catch (error) {
      throw new HttpsError("internal", "Deactivation failed.");
    }
  }
);

/**
 * 11. Notify group members on new message.
 */
/**
 * 11. Notify group members on new message. (Disabled as per user request)
 */
// export const notifyOnNewMessage = onDocumentCreated(
//   {
//     document: "groups/{groupId}/messages/{messageId}",
//     region: "europe-west2",
//   },
//   async (event) => {
//     const snapshot = event.data;
//     if (!snapshot) return;

//     const data = snapshot.data();
//     const { groupId } = event.params;
//     const { senderId, senderName, originalText } = data;

//     try {
//       const groupDoc = await firestore.collection("groups").doc(groupId).get();
//       const members = groupDoc.data()?.members as string[];
//       if (!members) return;

//       const tokens: string[] = [];
//       for (const memberId of members) {
//         if (memberId === senderId) continue;
//         const userDoc = await firestore.collection("users").doc(memberId).get();
//         const token = userDoc.data()?.fcmToken;
//         if (token) tokens.push(token);
//       }

//       if (tokens.length > 0) {
//         await getMessaging().sendEachForMulticast({
//           tokens,
//           notification: { title: `New message from ${senderName}`, body: originalText },
//           data: { groupId, senderId, screen: "chat", type: "chat" }, // Added type: "chat"
//           android: { priority: "high" },
//         });
//       }
//     } catch (e) {
//       logger.error("notifyOnNewMessage error", e);
//     }
//   }
// );

/**
 * 13. Notify group members when a new game is created.
 */
export const notifyOnGameCreated = onDocumentCreated(
  {
    document: "groups/{groupId}/games/{gameId}",
    region: "europe-west2",
  },
  async (event) => {
    const snapshot = event.data;
    if (!snapshot) return;

    const game = snapshot.data();
    const { groupId } = event.params;
    const players = game.players as string[]; // List of UIDs
    const creatorId = players[0]; // Assuming first player is creator

    try {
      const creatorDoc = await firestore.collection("users").doc(creatorId).get();
      const creatorName = creatorDoc.data()?.displayName || "Someone";

      const tokens: string[] = [];
      for (const memberId of players) {
        if (memberId === creatorId) continue;
        const userDoc = await firestore.collection("users").doc(memberId).get();
        const token = userDoc.data()?.fcmToken;
        if (token) tokens.push(token);
      }

      if (tokens.length > 0) {
        await getMessaging().sendEachForMulticast({
          tokens,
          notification: {
            title: "🎮 New Match Challenge!",
            body: `${creatorName} invited you to a match! Join now to play.`
          },
          data: {
            groupId,
            type: "match_invite",
            gameId: event.params.gameId
          },
          android: { priority: "high" },
        });

        // Save persistent notifications to Firestore for each opponent
        const savePromises = players.filter(id => id !== creatorId).map(memberId => {
          return firestore.collection("users").doc(memberId).collection("notifications").add({
            userId: memberId,
            type: "match_invite",
            message: `${creatorName} invited you to a match! Join now to play.`,
            referenceId: groupId,
            isRead: false,
            timestamp: admin.firestore.FieldValue.serverTimestamp(),
          });
        });

        await Promise.all(savePromises);
        logger.info(`Match notifications sent and saved for ${tokens.length} players.`);
      }
    } catch (e) {
      logger.error("notifyOnGameCreated error", e);
    }
  }
);

/**
 * 12. Generates topic content using Gemini AI.
 */
export const generateTopicContent = onCall(
  { region: 'europe-west2' },
  async (request: CallableRequest<GenerateTopicContentData>) => {
    if (!request.auth) throw new HttpsError("unauthenticated", "Auth required.");
    const apiKey = process.env.GEMINI_KEY;
    if (!apiKey) throw new HttpsError("internal", "AI service not configured.");

    const { topicId, topicName, language, nativeLanguage, languageStrength } = request.data;
    const genAI = new GoogleGenerativeAI(apiKey);
    const model = genAI.getGenerativeModel({ model: "gemini-2.5-flash" });

    const langSuffix = language.toLowerCase().replace(/\s+/g, '_');
    const lessonId = `${topicId}_${nativeLanguage}_${langSuffix}_quiz`;
    const lessonRef = firestore.collection("learning_topics").doc(topicId).collection("lessons").doc(lessonId);

    // 1. Check existing batch and 10-day constraint
    const lessonSnap = await lessonRef.get();
    let batchNumber = 1;

    if (lessonSnap.exists) {
      const data = lessonSnap.data();
      const lastGenerated = data?.lastGeneratedAt?.toDate();
      if (lastGenerated) {
        const now = new Date();
        const diffMs = now.getTime() - lastGenerated.getTime();
        const diffDays = diffMs / (1000 * 60 * 60 * 24);

        if (diffDays < 10) {
          throw new HttpsError("failed-precondition", `New content can only be generated every 10 days. Please wait ${Math.ceil(10 - diffDays)} more days.`);
        }
      }
      batchNumber = (data?.currentBatchNumber || 0) + 1;
    }

    const prompt = `You are a language teacher. Generate 15 quiz questions for the topic "${topicName}" to help a user learn ${language}.
    The user's native language is "${nativeLanguage}".
    This is batch #${batchNumber}. Ensure the questions are unique and different from previous batches.

    FORMAT RULES:
    1. The "questionText" MUST be in "${nativeLanguage}" (the language code or name provided).
    2. Each question MUST include a specific word or phrase from "${nativeLanguage}" inside double quotes.
    3. The "correctAnswer" and all "options" MUST be in "${language}".
    4. The difficulty level is "${languageStrength}". The difficulty level to determine how to frame the questions from words to phrases to sentences.

    EXAMPLE for topic 'Food' (Learning Arabic, Native English):
    "questionText": "Which meal is "rice"?",
    "correctAnswer": "Breakfast",
    "options": ["....", "....", "...", "..."]

    Output ONLY valid JSON in this format:
    {"quiz_questions": [{"questionText": "...", "options": ["...", "..."], "correctAnswer": "...", "transliterateCorrectAnswer": "transliterate the correctAnswer only"}], "notification_prompts": ["...", "..."]}`;

    try {
      const result = await model.generateContent(prompt);
      const response = await result.response;
      const responseText = response.text().trim();

      const jsonMatch = responseText.match(/\{[\s\S]*\}/);
      if (!jsonMatch) {
        logger.error("AI returned malformed content:", responseText);
        throw new HttpsError("internal", "AI failed to generate valid JSON content.");
      }

      const content: AiGeneratedContent = JSON.parse(jsonMatch[0]);

      const batch = firestore.batch();

      batch.set(firestore.collection("learning_topics").doc(topicId), {
        notificationPrompts: admin.firestore.FieldValue.arrayUnion(...content.notification_prompts)
      }, { merge: true });

      batch.set(lessonRef, {
        title: `Quiz: ${topicName} (${language})`,
        type: "quiz",
        language,
        nativeLanguage,
        strength: languageStrength,
        topicId,
        lastGeneratedAt: admin.firestore.FieldValue.serverTimestamp(),
        currentBatchNumber: batchNumber
      }, { merge: true });

      content.quiz_questions.forEach((q, index) => {
        const qRef = lessonRef.collection("questions").doc();
        batch.set(qRef, {
          ...q,
          strength: languageStrength,
          createdAt: admin.firestore.FieldValue.serverTimestamp(),
          batchNumber: batchNumber,
          orderInBatch: index + 1
        });
      });

      await batch.commit();
      return {
        success: true,
        message: `Successfully generated batch #${batchNumber} with ${content.quiz_questions.length} questions for ${topicName} in ${language}.`
      };
    } catch (e: any) {
      logger.error("generateTopicContent failed", e);
      if (e instanceof HttpsError) throw e;
      throw new HttpsError("internal", `Generation failed: ${e.message || "Unknown error"}`);
    }
  }
);
