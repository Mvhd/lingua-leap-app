import 'dart:async';
import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:lingua_leap/features/learning/services/learning_service.dart';
import 'package:lingua_leap/models/group_model.dart';
import 'package:lingua_leap/models/game_model.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:lingua_leap/features/chat/services/chat_service.dart';

class GameService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  //call instance of firebase function
  final FirebaseFunctions _functions = FirebaseFunctions.instanceFor(region: 'europe-west2');

  /// Calls the `findGame` Cloud Function to find a game partner.
  Future<Map<String, dynamic>> findGamePartner(GroupModel group, String strength, String topic, String topicId, String language) async {
    try {
      final callable = _functions.httpsCallable('findGame');
      final result = await callable.call<Map<String, dynamic>>({
        'topicId': topicId,
        'languageStrength': strength,
        'language': language,
        'groupId': group.groupId,
      });
      return result.data;
    } on FirebaseFunctionsException catch (e) {
      debugPrint("Cloud Function Error in findGamePartner: ${e.code} ${e.message}");
      throw Exception(e.message);
    } catch (e) {
      debugPrint("An unknown error occurred in findGamePartner: $e");
      throw Exception("An unknown error occurred while finding a game.");
    }
  }

  /// Sends an invitation to a player in the pool.
  Future<void> invitePlayer(String targetPlayerId, String topicId, String strength, String groupId, String language) async {
    try {
      final callable = _functions.httpsCallable('invitePlayer');
      await callable.call({
        'targetPlayerId': targetPlayerId,
        'topicId': topicId,
        'languageStrength': strength,
        'groupId': groupId,
        'language': language,
      });
    } catch (e) {
      debugPrint("Error inviting player: $e");
      // Check if target matchmaking pool document was updated to 'invited' or 'matched'
      try {
        final snap = await _firestore.collection('matchmakingPool').doc(targetPlayerId).get();
        if (snap.exists && (snap.data()?['status'] == 'invited' || snap.data()?['status'] == 'matched')) {
          debugPrint("MATCHMAKING: Target pool doc updated to ${snap.data()?['status']}. Treating invite as successful.");
          return;
        }
      } catch (checkErr) {
        debugPrint("Error checking target pool status: $checkErr");
      }
      throw Exception("Failed to send invitation.");
    }
  }

  /// Responds to a matchmaking invitation.
  Future<void> respondToMatchInvite(String inviterId, bool accept) async {
    debugPrint("MATCHMAKING: Responding to invite from $inviterId. Accept: $accept");
    try {
      final callable = _functions.httpsCallable('respondToInvite');
      await callable.call({
        'inviterId': inviterId,
        'response': accept ? 'accepted' : 'declined',
      });
    } on FirebaseFunctionsException catch (e) {
      debugPrint("Cloud Function Error in respondToMatchInvite: ${e.code} ${e.message}");
      // Often 'internal' errors here mean the pool document status changed during the call
    } catch (e) {
      debugPrint("Error responding to invite: $e");
    }
  }

  /// Retracts an invitation sent by the current user.
  Future<void> retractMatchInvite(String targetPlayerId) async {
    debugPrint("MATCHMAKING: Retracting invite to $targetPlayerId");
    try {
      final callable = _functions.httpsCallable('retractMatchInvite');
      await callable.call({'targetPlayerId': targetPlayerId});
    } catch (e) {
      debugPrint("Error retracting invite: $e");
    }
  }

  /// Registers a user in the pool with strictly Language and Strength
  Future<void> registerInPool(String userId, String strength, String language, String groupId) async {
    try {
      final callable = _functions.httpsCallable('findGame'); // findGame handles registration
      await callable.call({
        'topicId': 'initial_registration', 
        'languageStrength': strength,
        'language': language,
        'groupId': groupId,
      });
    } catch (e) {
      debugPrint("Error registering in global pool: $e");
    }
  }

  /// Stream of potential opponents filtered by Language AND Strength from the GLOBAL USERS collection
  Stream<List<Map<String, dynamic>>> getPotentialOpponentsStream(String currentGroupId, String targetLanguage, String strength) {
    debugPrint("MATCHMAKING: Global query for Language: $targetLanguage AND Strength: $strength");
    
    return _firestore
        .collection('users')
        .where('learningLanguages', arrayContains: targetLanguage)
        .where('languageStrength', isEqualTo: strength)
        .limit(50)
        .snapshots()
        .map((snapshot) {
      final String? currentUserId = _auth.currentUser?.uid;
      debugPrint("MATCHMAKING: Firestore returned ${snapshot.docs.length} docs. Current UID: $currentUserId");
      
      final List<Map<String, dynamic>> results = [];

      for (var doc in snapshot.docs) {
        final data = doc.data();
        final bool isMe = doc.id == currentUserId;
        
        // Discoverable by default: treat missing field as true
        final bool isLocationEnabled = data['isLocationEnabled'] ?? true; 
        
        debugPrint("MATCHMAKING: User ${doc.id} (${data['displayName']}). isMe: $isMe, isLocationEnabled: $isLocationEnabled");

        if (!isMe && isLocationEnabled) {
          results.add({
            'uid': doc.id,
            'strengthMatch': true, // Already filtered by strength in query
            'playerInfo': {
              'uid': doc.id,
              'displayName': data['displayName'] ?? 'User',
              'photoURL': data['profilePictureUrl'],
              'location': data['location'],
              'totalScore': data['totalScore'] ?? 0,
              'languageStrength': data['languageStrength'],
            }
          });
        }
      }

      debugPrint("MATCHMAKING: Returning ${results.length} filtered users.");
      return results;
    });
  }

  /// Calls the `cancelMatchmaking` Cloud Function to remove the user from the pool.
  Future<void> cancelMatchmaking(String matchmakingId) async {
    try {
      final callable = _functions.httpsCallable('cancelMatchmaking');
      await callable.call({'matchmakingId': matchmakingId});
    } on FirebaseFunctionsException catch (e) {
      // It's safe to ignore errors here, as the user might be trying to cancel
      // a match that was already made. The Cloud Function handles security.
      debugPrint("Error canceling matchmaking (client-side): ${e.message}");
    }
  }

  /// Updates an active game status to 'cancelled'.
  Future<void> cancelActiveGame(String? groupId, String gameId) async {
    try {
      final gameRef = groupId != null
          ? _firestore.collection('groups').doc(groupId).collection('games').doc(gameId)
          : _firestore.collection('games').doc(gameId);
      
      await gameRef.update({'status': GameStatus.cancelled.name});
    } catch (e) {
      debugPrint("Error canceling active game: $e");
    }
  }

  /// Removes a player from an active game. If only one player remains, the game is cancelled.
  Future<void> leaveGame(String? groupId, String gameId, String userId) async {
    try {
      final gameRef = groupId != null
          ? _firestore.collection('groups').doc(groupId).collection('games').doc(gameId)
          : _firestore.collection('games').doc(gameId);

      final doc = await gameRef.get();
      if (!doc.exists) return;

      final data = doc.data() as Map<String, dynamic>;
      List<String> players = List<String>.from(data['players'] ?? []);
      Map<String, int> scores = Map<String, dynamic>.from(data['scores'] ?? {}).map((k, v) => MapEntry(k, v as int));
      String currentPlayerId = data['currentPlayerId'] ?? '';

      if (!players.contains(userId)) return;

      players.remove(userId);
      scores.remove(userId);

      if (players.length < 2) {
        // Not enough players to continue
        await gameRef.update({'status': GameStatus.cancelled.name});
      } else {
        final Map<String, dynamic> updates = {
          'players': players,
          'scores': scores,
        };

        // If the leaving player was the current player, skip to next available player
        if (currentPlayerId == userId) {
          updates['currentPlayerId'] = players.first; 
        }

        await gameRef.update(updates);
      }
    } catch (e) {
      debugPrint("Error leaving game: $e");
    }
  }

  /// Updates a group game status to 'inProgress' to signal the creator to start.
  Future<void> joinGroupGame(String groupId, String gameId) async {
    try {
      await _firestore
          .collection('groups')
          .doc(groupId)
          .collection('games')
          .doc(gameId)
          .update({'status': GameStatus.inProgress.name});
    } catch (e) {
      debugPrint("Error joining group game: $e");
    }
  }

  /// Creates a new game document and sets its initial state.
  /// Refactored to wait for at least one opponent to join before returning success.
  Future<dynamic> startGame(GroupModel group, String? strength, String? topicId, String? lessonId, {List<String>? selectedPlayers}) async {
    final gameRef = _firestore.collection('groups').doc(group.groupId).collection('games').doc();
    final players = selectedPlayers ?? group.members;
    final initialScores = {for (var member in players) member: 0};
    final LearningService learning = LearningService();

    final List<Map<String, dynamic>> prompts = await learning.getQuizQuestionsGames(
      topicId: topicId,
      lessonId: lessonId,
      strength: strength,
      groupCurrentLanguage: group.currentLanguage,
    );

    if (prompts.isEmpty) {
      return {
        "success": false,
        "message": "No questions available for ${group.currentLanguage}. Please generate content in the Quiz screen after attending classes."
      };
    }

    final firstPrompt = prompts[Random().nextInt(prompts.length)];

    final gameData = {
      'gameId': gameRef.id,
      'topic': topicId ?? group.learningTopicId,
      'friendlyTopic': topicId ?? group.learningTopicId,
      'currentLanguage': group.currentLanguage,
      'languageStrength': strength,
      'groupId': group.groupId,
      'status': GameStatus.waiting.name, // Start in waiting mode
      'players': players,
      'scores': initialScores,
      'currentPlayerId': players.first, // Start with the first member
      'createdAt': Timestamp.now(),
      'turnStartTime': null, // Don't start timer until player is ready
      'waitingStartTime': Timestamp.now(),
      'currentPrompt': firstPrompt['prompt'],
      'targetTranslation': firstPrompt['translation'] ?? firstPrompt['targetTranslation'],
      'questionCount': 1,
    };
    
    await gameRef.set(gameData);

    // Send a message to the group chat to trigger a push notification
    try {
      final ChatService chatService = ChatService();
      final String currentUserId = _auth.currentUser!.uid;
      final userDoc = await _firestore.collection('users').doc(currentUserId).get();
      final senderName = userDoc.data()?['displayName'] ?? "Someone";
      
      await chatService.sendMessage(
        group.groupId,
        "🎮 $senderName started a Voice Match match on \"${topicId ?? group.learningTopicId}\"! Join now!",
      );
    } catch (e) {
      debugPrint("Error sending game start message: $e");
    }

    // Wait for someone to join (status becomes inProgress)
    final completer = Completer<dynamic>();
    final subscription = gameRef.snapshots().listen((snapshot) {
      debugPrint("GAME SERVICE: Snapshot received. Status: ${snapshot.data()?['status']}");
      if (snapshot.exists && snapshot.data()?['status'] == GameStatus.inProgress.name) {
        debugPrint("GAME SERVICE: Opponent joined! Completing future.");
        if (!completer.isCompleted) {
          completer.complete({
            "success": true,
            "gameId": gameRef.id,
          });
        }
      }
    });

    try {
      // Timeout after 45 seconds if nobody joins
      return await completer.future.timeout(const Duration(seconds: 45));
    } catch (e) {
      // If timed out, cancel the game doc
      await cancelActiveGame(group.groupId, gameRef.id);
      return {
        "success": false,
        "message": "Timed out waiting for opponents to join."
      };
    } finally {
      subscription.cancel();
    }
  }

  /// Listens to real-time updates for a specific game.
  Stream<GameModel> getGameStateStream(String? groupId, String gameId) {
    if (groupId != null) {
      return _firestore
          .collection('groups')
          .doc(groupId)
          .collection('games')
          .doc(gameId)
          .snapshots()
          .map((doc) => GameModel.fromSnapshot(doc));
    } else {
      return _firestore
          .collection('games')
          .doc(gameId)
          .snapshots()
          .map((doc) => GameModel.fromSnapshot(doc));
    }
  }

  /// Listens for active games in a group that the user is invited to.
  Stream<List<GameModel>> getGroupGamesStream(String groupId) {
    return _firestore
        .collection('groups')
        .doc(groupId)
        .collection('games')
        .where('status', whereIn: [GameStatus.waiting.name, GameStatus.inProgress.name])
        .snapshots()
        .map((snapshot) {
      final games = snapshot.docs.map((doc) => GameModel.fromSnapshot(doc)).toList();
      // Sort latest first
      games.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return games;
    });
  }

  /// Submits the transcribed text to a Cloud Function for validation, then updates the game state.
  Future<bool> submitTurn(GameModel currentGame, String transcribedText) async {
    bool isCorrect = false;
    if (transcribedText.isNotEmpty) {
      try {
        final callable = _functions.httpsCallable('validateTranslation');
        final result = await callable.call<Map<String, dynamic>>({
          'transcribedText': transcribedText,
          'targetText': currentGame.targetTranslation,
        });

        isCorrect = result.data['isCorrect'] ?? false;

      } on FirebaseFunctionsException catch (e) {
        debugPrint("Cloud Function Error: ${e.code} ${e.message}");
        isCorrect = false;
      }
    }

    final scores = currentGame.scores;
    if (isCorrect) {
      scores[currentGame.currentPlayerId] = (scores[currentGame.currentPlayerId] ?? 0) + 10;
      try {
        final userDocRef = _firestore.collection('users').doc(currentGame.currentPlayerId);
        await userDocRef.update({'totalScore': FieldValue.increment(10)});

        // Update group-specific score if this is a group game
        if (currentGame.groupId != null) {
          await _firestore.collection('groups').doc(currentGame.groupId).update({
            'score': FieldValue.increment(10)
          });
        }
      } catch (e) {
        debugPrint("Failed to update scores: $e");
      }
    }

    final currentPlayerIndex = currentGame.players.indexOf(currentGame.currentPlayerId);
    final nextPlayerIndex = (currentPlayerIndex + 1) % currentGame.players.length;
    final nextPlayerId = currentGame.players[nextPlayerIndex];

    final gameRef = currentGame.groupId != null
        ? _firestore.collection('groups').doc(currentGame.groupId).collection('games').doc(currentGame.gameId)
        : _firestore.collection('games').doc(currentGame.gameId);

    if (currentGame.questionCount >= 10) {
      // End game
      await gameRef.update({
        'scores': scores,
        'status': GameStatus.finished.name,
      });
    } else {
      // Continue game: Fetch fresh prompts
      final LearningService learning = LearningService();
      final List<Map<String, dynamic>> prompts = await learning.getQuizQuestionsGames(
        topicId: currentGame.topic, 
        strength: currentGame.languageStrength,
        groupCurrentLanguage: currentGame.currentLanguage,
      );

      if (prompts.isEmpty) {
        // If no more prompts are found for the specific language, we might have to end the game early
        // or loop back to previous ones. For now, let's end it to avoid cross-language confusion.
        await gameRef.update({
          'scores': scores,
          'status': GameStatus.finished.name,
        });
        return isCorrect;
      }

      final nextPrompt = prompts[Random().nextInt(prompts.length)];

      await gameRef.update({
        'scores': scores,
        'currentPlayerId': nextPlayerId,
        'currentPrompt': nextPrompt['prompt'],
        'targetTranslation': nextPrompt['translation'] ?? nextPrompt['targetTranslation'],
        'questionCount': currentGame.questionCount + 1,
        'turnStartTime': null, // Reset timer for next player
        'waitingStartTime': Timestamp.now(),
      });
    }

    return isCorrect;
  }

  /// Handles turn timeout by skipping to the next player.
  Future<void> handleTurnTimeout(GameModel currentGame) async {
    debugPrint("TIMEOUT: Turn timed out for ${currentGame.currentPlayerId}");
    // We reuse submitTurn logic with an empty string to indicate a fail/timeout
    await submitTurn(currentGame, "");
  }

  /// Sets the turn start time to the current moment.
  Future<void> startTurn(String? groupId, String gameId) async {
    final gameRef = groupId != null
        ? _firestore.collection('groups').doc(groupId).collection('games').doc(gameId)
        : _firestore.collection('games').doc(gameId);
    await gameRef.update({
      'turnStartTime': Timestamp.now(),
      'waitingStartTime': null,
    });
  }

  /// Initializes a matchmade game that is in 'starting' state.
  Future<void> initializeMatchmadeGame(GameModel game) async {
    if (game.status != GameStatus.waiting && game.currentPrompt.isNotEmpty) return;

    final LearningService learning = LearningService();
    final List<Map<String, dynamic>> prompts = await learning.getQuizQuestionsGames(
      topicId: game.topic,
      strength: game.languageStrength,
      groupCurrentLanguage: game.currentLanguage,
    );

    if (prompts.isEmpty) return;

    final firstPrompt = prompts[Random().nextInt(prompts.length)];

    await _firestore.collection('games').doc(game.gameId).update({
      'status': GameStatus.inProgress.name,
      'currentPrompt': firstPrompt['prompt'],
      'targetTranslation': firstPrompt['translation'] ?? firstPrompt['targetTranslation'],
      'currentPlayerId': game.players.first,
      'questionCount': 1,
      'turnStartTime': null,
      'waitingStartTime': Timestamp.now(),
    });
  }
}
