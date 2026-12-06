import 'package:cloud_firestore/cloud_firestore.dart';

class MessageModel {
  final String id;
  final String senderId;
  final String groupId;
  final String senderName;
  final String text;
  final Timestamp timestamp;
  final bool? isEdited;
  final String? replyingToMessageId;
  final String? replyingToMessageText; // Or just a snippet
  final String? replyingToSenderName;
  final String originalText;   // What the user actually typed
  final String? translatedText; // What the AI translated it to
  final String? senderLanguageCode; // ** NEW: The native language of the sender **

  MessageModel({
    required this.id,
    required this.groupId,
    required this.senderId,
    required this.senderName,
    required this.text,
    required this.timestamp,
    this.isEdited,
    this.replyingToMessageId,
    this.replyingToMessageText,
    this.replyingToSenderName,
    required this.originalText,
    this.translatedText,
    this.senderLanguageCode,
  });

  /// Converts the MessageModel instance to a JSON map for Firestore.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'groupId': groupId,
      'senderId': senderId,
      'senderName': senderName,
      'text': text,
      'timestamp': timestamp,
      'isEdited': isEdited ?? false, // Default to false if not provided'
      'replyingToMessageId': replyingToMessageId,
      'replyingToMessageText': replyingToMessageText,
      'replyingToSenderName': replyingToSenderName,
      'originalText': originalText,
      'senderLanguageCode': senderLanguageCode,
    };
  }

  /// Creates a MessageModel from a Firestore document snapshot.
  factory MessageModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return MessageModel(
      id: doc.id,
      groupId: data['groupId'] ?? '', // Ensure groupId is always present,
      senderId: data['senderId'] ?? '',
      senderName: data['senderName'] ?? 'Unknown User',
      text: data['text'] ?? '',
      timestamp: data['timestamp'] ?? Timestamp.now(),
      isEdited: data['isEdited'] as bool?,
      replyingToMessageId: data['replyingToMessageId'] as String?,
      replyingToMessageText: data['replyingToMessageText'] as String?,
      replyingToSenderName: data['replyingToSenderName'] as String?,
      originalText: data['originalText'] ?? '',
      translatedText: data['translatedText'],
      senderLanguageCode: data['senderLanguageCode'] as String?,
    );
  }
}