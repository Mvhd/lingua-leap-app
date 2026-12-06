import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:lingua_leap/models/group_model.dart';

class GroupService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Helper function to generate a random code **
  String _generateGroupCode() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();
    return String.fromCharCodes(Iterable.generate(
      6, (_) => chars.codeUnitAt(random.nextInt(chars.length)),
    ));
  }

  /// Creates a new group document in Firestore.
  Future<void> createGroup(String groupName, String language, {String? groupMotto}) async {
    final User? currentUser = _auth.currentUser;
    if (currentUser == null) throw Exception("You must be logged in.");
    if (groupName.trim().isEmpty || language.trim().isEmpty) throw Exception("Fields cannot be empty.");

    try {
      final newGroupRef = _firestore.collection('groups').doc();
      final groupCode = _generateGroupCode(); 

      final newGroup = GroupModel(
        groupId: newGroupRef.id,
        groupName: groupName.trim(),
        creatorId: currentUser.uid,
        members: [currentUser.uid],
        currentLanguage: language.trim(),
        createdAt: Timestamp.now(),
        groupCode: groupCode,
        groupMotto: groupMotto?.trim(),
      );

      await newGroupRef.set(newGroup.toJson());
    } catch (e) {
      debugPrint("Error creating group: $e");
      throw Exception("Could not create the group.");
    }
  }

  /// Allows the current user to join a group using its code.
  Future<void> joinGroupWithCode(String groupCode) async {
    final User? currentUser = _auth.currentUser;
    if (currentUser == null) throw Exception("You must be logged in.");
    if (groupCode.trim().isEmpty) throw Exception("Please enter a group code.");

    final querySnapshot = await _firestore
        .collection('groups')
        .where('groupCode', isEqualTo: groupCode.trim().toUpperCase())
        .limit(1)
        .get();

    if (querySnapshot.docs.isEmpty) {
      throw Exception("Invalid group code. Please check and try again.");
    }

    final groupDoc = querySnapshot.docs.first;
    final group = GroupModel.fromSnapshot(groupDoc);

    if (group.members.contains(currentUser.uid)) {
      throw Exception("You are already a member of this group.");
    }

    if (group.members.length >= group.maxMembers) {
      throw Exception("This group is full.");
    }

    try {
      await groupDoc.reference.update({
        'members': FieldValue.arrayUnion([currentUser.uid]),
        'pendingInvites': FieldValue.arrayRemove([currentUser.uid]) // Remove from invites if present
      });
    } catch (e) {
      debugPrint("Error joining group: $e");
      throw Exception("Could not join the group.");
    }
  }

  /// Invites a user to a group and sends a notification.
  Future<void> inviteUserToGroup(String groupId, String groupName, String invitedUserId) async {
    final User? currentUser = _auth.currentUser;
    if (currentUser == null) return;

    try {
      // 1. Add to pendingInvites in the group document
      await _firestore.collection('groups').doc(groupId).update({
        'pendingInvites': FieldValue.arrayUnion([invitedUserId])
      });

      // 2. Create a notification for the invited user
      await _firestore
          .collection('users')
          .doc(invitedUserId)
          .collection('notifications')
          .add({
        'userId': invitedUserId,
        'type': 'invite', // Normalized type
        'message': '${currentUser.displayName ?? "Someone"} invited you to join $groupName',
        'referenceId': groupId,
        'isRead': false,
        'timestamp': FieldValue.serverTimestamp(),
      });

    } catch (e) {
      debugPrint("Error inviting user: $e");
      throw Exception("Failed to send invitation.");
    }
  }

  /// Accepts a pending invitation.
  Future<void> acceptInvitation(String groupId) async {
    final User? currentUser = _auth.currentUser;
    if (currentUser == null) throw Exception("You must be logged in.");

    final groupRef = _firestore.collection('groups').doc(groupId);
    final groupDoc = await groupRef.get();
    
    if (!groupDoc.exists) throw Exception("Group not found.");
    
    final group = GroupModel.fromSnapshot(groupDoc);
    
    if (group.members.length >= group.maxMembers) {
      throw Exception("This group is full.");
    }

    try {
      await groupRef.update({
        'members': FieldValue.arrayUnion([currentUser.uid]),
        'pendingInvites': FieldValue.arrayRemove([currentUser.uid])
      });
    } catch (e) {
      debugPrint("Error accepting invitation: $e");
      throw Exception("Could not join the group.");
    }
  }

  ///Declines a pending invitation.
  Future<void> declineInvitation(String groupId) async {
    final User? currentUser = _auth.currentUser;
    if (currentUser == null) throw Exception("You must be logged in.");

    try {
      await _firestore.collection('groups').doc(groupId).update({
        'pendingInvites': FieldValue.arrayRemove([currentUser.uid])
      });
    } catch (e) {
      debugPrint("Error declining invitation: $e");
      throw Exception("Could not decline the invitation.");
    }
  }

  ///Allows the inviter/creator to cancel a pending invitation.
  Future<void> cancelInvitation(String groupId, String userId) async {
    final User? currentUser = _auth.currentUser;
    if (currentUser == null) throw Exception("You must be logged in.");

    try {
      final groupDoc = await _firestore.collection('groups').doc(groupId).get();
      if (!groupDoc.exists) throw Exception("Group not found.");
      
      final group = GroupModel.fromSnapshot(groupDoc);
      if (group.creatorId != currentUser.uid) {
        throw Exception("Only the creator can cancel invitations.");
      }

      await _firestore.collection('groups').doc(groupId).update({
        'pendingInvites': FieldValue.arrayRemove([userId])
      });
    } catch (e) {
      debugPrint("Error cancelling invitation: $e");
      throw Exception("Could not cancel the invitation.");
    }
  }

  /// Allows a user to leave a group.
  Future<void> leaveGroup(String groupId) async {
    final User? currentUser = _auth.currentUser;
    if (currentUser == null) throw Exception("You must be logged in.");

    try {
      await _firestore.collection('groups').doc(groupId).update({
        'members': FieldValue.arrayRemove([currentUser.uid])
      });
    } catch (e) {
      debugPrint("Error leaving group: $e");
      throw Exception("Could not leave the group.");
    }
  }

  /// Allows the creator to remove a member from the group.
  Future<void> removeMember(String groupId, String memberId) async {
    final User? currentUser = _auth.currentUser;
    if (currentUser == null) throw Exception("You must be logged in.");

    try {
      final groupDoc = await _firestore.collection('groups').doc(groupId).get();
      if (!groupDoc.exists) throw Exception("Group not found.");
      
      final group = GroupModel.fromSnapshot(groupDoc);
      if (group.creatorId != currentUser.uid) {
        throw Exception("Only the creator can remove members.");
      }

      if (memberId == group.creatorId) {
        throw Exception("The creator cannot be removed.");
      }

      await _firestore.collection('groups').doc(groupId).update({
        'members': FieldValue.arrayRemove([memberId])
      });
    } catch (e) {
      debugPrint("Error removing member: $e");
      throw Exception("Could not remove member.");
    }
  }

  /// Allows the creator to delete the entire group.
  Future<void> deleteGroup(String groupId) async {
    final User? currentUser = _auth.currentUser;
    if (currentUser == null) throw Exception("You must be logged in.");

    try {
      final groupDoc = await _firestore.collection('groups').doc(groupId).get();
      if (!groupDoc.exists) throw Exception("Group not found.");
      
      final group = GroupModel.fromSnapshot(groupDoc);
      if (group.creatorId != currentUser.uid) {
        throw Exception("Only the creator can delete the group.");
      }

      await _firestore.collection('groups').doc(groupId).delete();
    } catch (e) {
      debugPrint("Error deleting group: $e");
      throw Exception("Could not delete the group.");
    }
  }

  /// Returns a stream of groups where the user has a pending invitation.
  Stream<List<GroupModel>> getPendingInvitations() {
    final User? currentUser = _auth.currentUser;
    if (currentUser == null) return Stream.value([]);

    return _firestore
        .collection('groups')
        .where('pendingInvites', arrayContains: currentUser.uid)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => GroupModel.fromSnapshot(doc)).toList())
        .handleError((error) {
      debugPrint("MATCHMAKING ERROR: getPendingInvitations failed: $error");
      return <GroupModel>[];
    });
  }

  /// Returns a real-time stream of groups the current user is a member of.
  Stream<List<GroupModel>> getUserGroups() {
    final User? currentUser = _auth.currentUser;
    if (currentUser == null) return Stream.value([]);

    return _firestore
        .collection('groups')
        .where('members', arrayContains: currentUser.uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => GroupModel.fromSnapshot(doc)).toList();
    }).handleError((error) {
      debugPrint("MATCHMAKING ERROR: getUserGroups failed: $error");
      return <GroupModel>[];
    });
  }

  Future<List<String>> getLanguageNames() async {
    try {
      final snapshot = await _firestore.collection('supported_languages').get();
      return snapshot.docs.map((doc) => doc.data()['name'] as String).toList();
    } catch (e) {
      debugPrint("MATCHMAKING ERROR: getLanguageNames failed: $e");
      return [];
    }
  }
}