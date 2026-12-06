import 'package:cloud_firestore/cloud_firestore.dart';

enum NotificationType { chat, promo, alert, invite, matchInvite }

class NotificationModel {
  final String id;
  final String userId;
  final NotificationType type;
  final String message;
  final String referenceId; // e.g., groupId for chat messages
  final bool isRead;
  final Timestamp timestamp;

  NotificationModel({
    required this.id,
    required this.userId,
    required this.type,
    required this.message,
    required this.referenceId,
    required this.isRead,
    required this.timestamp,
  });

  factory NotificationModel.fromSnapshot(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    final typeStr = (data['type'] as String).toLowerCase();
    
    NotificationType parsedType;
    if (typeStr.contains('match_invite')) {
      parsedType = NotificationType.matchInvite;
    } else if (typeStr.contains('chat')) {
      parsedType = NotificationType.chat;
    } else if (typeStr.contains('promo')) {
      parsedType = NotificationType.promo;
    } else if (typeStr.contains('invite')) {
      parsedType = NotificationType.invite;
    } else {
      parsedType = NotificationType.alert;
    }

    return NotificationModel(
      id: doc.id,
      userId: data['userId'],
      type: parsedType,
      message: data['message'],
      referenceId: data['referenceId'],
      isRead: data['isRead'],
      timestamp: data['timestamp'],
    );
  }
}
