import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:lingua_leap/models/message_model.dart';

class ChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFunctions _functions = FirebaseFunctions.instanceFor(region: 'europe-west2');

  /// Sends a message to a specific group's chat.
  // Method to send a message
  Future<void> sendMessage(String groupId, String messageText,{
    String? replyingToMessageId,
    String? replyingToMessageText,
    String? replyingToSenderName,
    String? senderLanguageCode, // ** NEW: Optional language code **
  }) async {
    final User? currentUser = _auth.currentUser;

    if (currentUser == null) {
      debugPrint("Error sending message: User not authenticated.");
      throw Exception("User not authenticated. Could not send message.");
    }

    if (messageText.trim().isEmpty) {
      debugPrint("Error sending message: Message text is empty.");
      // Optionally throw an exception or just return if you don't want to send empty messages
      // throw Exception("Cannot send an empty message.");
      return;
    }

    String senderName = "Anonymous User"; // Default fallback

    try {
      // 1. Fetch the sender's display name from your 'users' collection
      try {
        DocumentSnapshot userDoc = await _firestore.collection('users').doc(currentUser.uid).get();
        if (userDoc.exists && userDoc.data() != null) {
          senderName = (userDoc.data()! as Map<String, dynamic>)['displayName'] ?? senderName;
        } else {
          debugPrint("Sender's user document not found or has no data. UID: ${currentUser.uid}");
          // Fallback to Firebase Auth display name if user doc is missing, though your setup implies it should exist
          senderName = currentUser.displayName ?? senderName;
        }
      } catch (e) {
        debugPrint("Error fetching sender's name from Firestore: $e. Using fallback.");
        // Fallback to Firebase Auth display name on error
        senderName = currentUser.displayName ?? senderName;
      }

      final Map<String, dynamic> messageData = {
        'senderId': currentUser.uid,
        'groupId': groupId, // This should be the ID of the parent group document
        'text': messageText.trim(),
        'senderName': senderName, // Using the fetched or fallback name
        'timestamp': FieldValue.serverTimestamp(),
        'originalText': messageText.trim(), // ** SAVE AS originalText **
        'translatedText': null, // This will be filled in by the Cloud Function
        'senderLanguageCode': senderLanguageCode, // ** SAVE SENDER LANGUAGE CODE **
        'isEdited': false,
        'replyingToMessageId': replyingToMessageId,
        'replyingToMessageText': replyingToMessageText,
        'replyingToSenderName': replyingToSenderName,
        // Any other fields?
      };

      // VITAL DEBUGGING: Print all relevant info before the write operation
      debugPrint("---------------------------------------------");
      debugPrint("DEBUG: Preparing to send message (ChatService).");
      debugPrint("Authenticated User UID (request.auth.uid): ${currentUser.uid}");
      debugPrint("Target Group ID (from parameter, for path and data.groupId): $groupId");
      debugPrint("Fetched Sender Name: $senderName");
      debugPrint("Message Data being sent (for request.resource.data):");
      messageData.forEach((key, value) {
        debugPrint("  $key: $value (${value.runtimeType})");
      });
      debugPrint("---------------------------------------------");

      await _firestore
          .collection('groups')
          .doc(groupId)
          .collection('messages')
          .add(messageData);

      debugPrint("Message sent successfully to Firestore from ChatService.");

    } on FirebaseException catch (e) {
      debugPrint("FirebaseException in ChatService.sendMessage: ${e.code} - ${e.message}");
      debugPrint("Error details for FirebaseException: ${e.toString()}");
      // Provide a more specific error message to the UI if possible
      throw Exception('Could not send message. Firestore error: ${e.message ?? e.code}');
    } catch (e) {
      debugPrint("Generic error in ChatService.sendMessage: $e");
      debugPrint("Error details for generic exception: ${e.toString()}");
      throw Exception('Could not send message.');
    }
  }
  /// Returns a real-time stream of messages for a given group.
  Stream<List<MessageModel>> getMessagesStream(String groupId) {
    return _firestore
        .collection('groups')
        .doc(groupId)
        .collection('messages')
        .orderBy('timestamp', descending: true) // Order messages by time
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => MessageModel.fromSnapshot(doc)).toList();
    });
  }

  // In ChatService
  Future<void> editMessage(String groupId, String messageId, String newText) async {
    await _firestore
        .collection('groups')
        .doc(groupId)
        .collection('messages')
        .doc(messageId)
        .update({
      'text': newText,
      'isEdited': true, // Add this field to your model and Firestore
      'lastEditedAt': FieldValue.serverTimestamp(), // Optional
    });
  }

  //to delete a particular chat by a login user
  Future<void> deleteMessage(String groupId, String messageId) async {
    await _firestore
        .collection('groups')
        .doc(groupId)
        .collection('messages')
        .doc(messageId)
        .delete();
  }

  /// Calls the Cloud Function to translate a message on-demand. **
  Future<String> translateToNative(String textToTranslate, String groupTargetLanguageCode) async {
    try {
      final callable = _functions.httpsCallable('translateToNative');
      final result = await callable.call<Map<String, dynamic>>({
        'textToTranslate': textToTranslate,
        'nativeLanguage': groupTargetLanguageCode,
      });
      return result.data['translatedText'] ?? 'Translation failed.';
    } on FirebaseFunctionsException catch (e) {
      debugPrint("Cloud Function Error: ${e.code} ${e.message}");
      return 'Error translating.';
    }
  }

  Future<dynamic> translateMessageToGroupLanguage(String groupId, String originalText) async {
    try {
    final callable = _functions.httpsCallable('translateMessage'); // <<< CHECK THIS NAME
    final response = await callable.call(<String, dynamic>{
      'groupId': groupId,
      'originalText': originalText,
    });
    return response.data;
    } on FirebaseFunctionsException catch (e) {
      debugPrint("Cloud Function Error: ${e.code} ${e.message}");
      return 'Error translating.';
    }
  }

  /// ** Updates the user's typing status in a group. **
  Future<void> updateTypingStatus(String groupId, String userName, bool isTyping) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;

    final typingRef = _firestore
        .collection('groups')
        .doc(groupId)
        .collection('typingStatus')
        .doc(uid);

    if (isTyping) {
      await typingRef.set({
        'userName': userName,
        'timestamp': FieldValue.serverTimestamp(),
      });
    } else {
      await typingRef.delete();
    }
  }

  /// ** Returns a real-time stream of users currently typing in a group. **
  Stream<List<String>> getTypingUsersStream(String groupId) {
    return _firestore
        .collection('groups')
        .doc(groupId)
        .collection('typingStatus')
        .snapshots()
        .map((snapshot) {
      final currentUid = _auth.currentUser?.uid;
      return snapshot.docs
          .where((doc) => doc.id != currentUid) // Don't show "You are typing"
          .map((doc) => doc.data()['userName'] as String)
          .toList();
    });
  }

  /// ** Updates the user's presence status in a group classroom. **
  Future<void> updatePresence(String groupId, bool isOnline) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;

    final presenceRef = _firestore
        .collection('groups')
        .doc(groupId)
        .collection('presence')
        .doc(uid);

    if (isOnline) {
      await presenceRef.set({
        'lastActive': FieldValue.serverTimestamp(),
      });
    } else {
      await presenceRef.delete();
    }
  }

  /// ** Returns a stream of UIDs currently "live" in the classroom. **
  Stream<List<String>> getPresenceStream(String groupId) {
    return _firestore
        .collection('groups')
        .doc(groupId)
        .collection('presence')
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.id).toList());
  }
}