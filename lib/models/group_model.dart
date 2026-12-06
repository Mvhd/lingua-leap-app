import 'package:cloud_firestore/cloud_firestore.dart';

class GroupModel {
  final String groupId;
  final String groupName;
  final String creatorId;
  final List<String> members; // List of user UIDs
  final List<String> pendingInvites; // List of user UIDs invited but not yet joined
  final int maxMembers;
  final String currentLanguage;
  final Timestamp createdAt;
  final String groupCode;
  final String? groupMotto; // New field for group motto
  final int score; // New field for group-specific score
  final String? learningTopicId; // Optional field for learning topic ID

  GroupModel({
    required this.groupId,
    required this.groupName,
    required this.creatorId,
    required this.members,
    this.pendingInvites = const [],
    this.maxMembers = 5, // Requirement: max 5 members
    required this.currentLanguage,
    required this.createdAt,
    required this.groupCode,
    this.groupMotto,
    this.score = 0,
    this.learningTopicId,
  });

  /// Converts the GroupModel instance to a JSON map for Firestore.
  Map<String, dynamic> toJson() {
    return {
      'groupId': groupId,
      'groupName': groupName,
      'creatorId': creatorId,
      'members': members,
      'pendingInvites': pendingInvites,
      'maxMembers': maxMembers,
      'currentLanguage': currentLanguage,
      'createdAt': createdAt,
      'groupCode': groupCode,
      'groupMotto': groupMotto,
      'score': score,
      'learningTopicId': learningTopicId,
    };
  }

  /// Creates a GroupModel from a Firestore document snapshot.
  factory GroupModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return GroupModel(
      groupId: data['groupId'],
      groupName: data['groupName'],
      creatorId: data['creatorId'],
      members: List<String>.from(data['members'] ?? []),
      pendingInvites: List<String>.from(data['pendingInvites'] ?? []),
      maxMembers: data['maxMembers'] ?? 5,
      currentLanguage: data['currentLanguage'],
      createdAt: data['createdAt'],
      groupCode: data['groupCode'] ?? '',
      groupMotto: data['groupMotto'],
      score: data['score'] ?? 0,
      learningTopicId: data['learningTopicId'] ?? data['topicId'],
    );
  }
}