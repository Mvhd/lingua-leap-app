import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:lingua_leap/models/user_model.dart';
import '../../../models/language_strength.dart';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> addActiveGroupTopic(String uid, String topicId) async {

    try {
      await _firestore.collection('users').doc(uid).update({
        'activeGroupTopics': FieldValue.arrayUnion([topicId]),
      });
    } catch (e) {
      debugPrint("Error adding active topic: $e");
    }
  }

  /// ** Removes a topic from the user's active group topics list. **
  Future<void> removeActiveGroupTopic(String uid, String topicId) async {
    try {
      await _firestore.collection('users').doc(uid).update({
        'activeGroupTopics': FieldValue.arrayRemove([topicId]),
      });
    } catch (e) {
      debugPrint("Error removing active topic: $e");
    }
  }

  /// Creates a new user document in Firestore.
  /// This should be called immediately after a user signs up.
  Future<void> createUserDocument(User user, String? displayName) async {
    // We use the user's UID from Firebase Auth as the document ID.
    final userDocRef = _firestore.collection('users').doc(user.uid);

    // Use the name from the registration form, or from the Google profile,
    // or default to the email prefix if somehow both are null.
    final finalDisplayName = displayName ?? user.displayName ?? user.email?.split('@')[0] ?? 'New User';

    // Get the device's current locale
    final String deviceLanguage = WidgetsBinding.instance.platformDispatcher.locale.languageCode;

    final newUser = UserModel(
      uid: user.uid,
      email: user.email!,
      displayName: finalDisplayName,
      createdAt: Timestamp.now(), // Use a server timestamp
      searchKeywords: _generateSearchKeywords(finalDisplayName, user.email!),
      deviceLanguage: deviceLanguage,
    );

    try {
      // Use .set() to create the document.
      await userDocRef.set(newUser.toJson());
      debugPrint("Successfully created user document for UID: ${user.uid}");
    } catch (e) {
      debugPrint("Error creating user document: $e");
      // Optionally re-throw or handle the error as needed.
      throw Exception("Could not create user profile. Please try again.");
    }
  }

  /// ** NEW: Generates a list of lowercase prefix tokens for search indexing. **
  List<String> _generateSearchKeywords(String name, String email) {
    final Set<String> keywords = {};
    
    // Combine name and email parts
    final List<String> parts = [
      ...name.toLowerCase().split(RegExp(r'\s+')), // Split name by spaces
      email.toLowerCase(),
      email.split('@')[0].toLowerCase(), // Just the email prefix
    ];

    for (final part in parts) {
      for (int i = 1; i <= part.length; i++) {
        keywords.add(part.substring(0, i));
      }
    }
    
    return keywords.toList();
  }

  Future<UserModel?> getUserProfile(String uid) async {
    try {
      final docSnapshot = await _firestore.collection('users').doc(uid).get();
      if (docSnapshot.exists) {
        return UserModel.fromSnapshot(docSnapshot);
      }
      return null; // User document doesn't exist
    } catch (e) {
      debugPrint("Error fetching user profile: $e");
      throw Exception("Could not fetch user profile.");
    }
  }

  /// ** NEW: Searches for users by their display name or email. **
  Future<List<UserModel>> searchUsers(String query) async {
    if (query.isEmpty) return [];
    final String normalizedQuery = query.trim().toLowerCase();
    
    try {
      // 1. Dual Search using the optimized keyword index (Best Performance & Flexibility)
      // This handles multi-part names (first, middle, last), lowercase/uppercase, 
      // and email prefixes simultaneously.
      final keywordSnapshot = await _firestore
          .collection('users')
          .where('searchKeywords', arrayContains: normalizedQuery)
          .limit(20)
          .get();

      if (keywordSnapshot.docs.isNotEmpty) {
        return keywordSnapshot.docs.map((doc) => UserModel.fromSnapshot(doc)).toList();
      }

      // 2. FALLBACK for legacy users (before indexing was implemented)
      // We try a case-insensitive-ish prefix search on both display name and email.
      // Note: Firestore is natively case-sensitive, so we try multiple variations.
      final List<String> variations = [
        query.trim(), // Original
        query.trim().toLowerCase(), // all lower
        query.trim().substring(0, 1).toUpperCase() + query.trim().substring(1).toLowerCase(), // Capitalized
      ];

      final List<UserModel> legacyUsers = [];
      
      for (final v in variations.toSet()) {
        final nameQuery = await _firestore.collection('users')
            .where('displayName', isGreaterThanOrEqualTo: v)
            .where('displayName', isLessThanOrEqualTo: '$v\uf8ff')
            .limit(5).get();
        
        final emailQuery = await _firestore.collection('users')
            .where('email', isGreaterThanOrEqualTo: v)
            .where('email', isLessThanOrEqualTo: '$v\uf8ff')
            .limit(5).get();

        for (var doc in [...nameQuery.docs, ...emailQuery.docs]) {
          final user = UserModel.fromSnapshot(doc);
          if (!legacyUsers.any((u) => u.uid == user.uid)) {
            legacyUsers.add(user);
          }
        }
      }

      return legacyUsers;
    } catch (e) {
      debugPrint("Error searching users: $e");
      return [];
    }
  }

  /// ** NEW: Searches for users by their display name (case-insensitive start-with). **
  @Deprecated('Use searchUsers instead')
  Future<List<UserModel>> searchUsersByDisplayName(String query) async {
    if (query.isEmpty) return [];
    try {
      final snapshot = await _firestore
          .collection('users')
          .where('displayName', isGreaterThanOrEqualTo: query)
          .where('displayName', isLessThanOrEqualTo: '$query\uf8ff')
          .limit(10)
          .get();

      return snapshot.docs.map((doc) => UserModel.fromSnapshot(doc)).toList();
    } catch (e) {
      debugPrint("Error searching users: $e");
      return [];
    }
  }

  /// ** NEW: Updates the learning languages for a specific user. **
  Future<void> updateLearningLanguages(String uid, List<String> languages) async {
    try {
      await _firestore.collection('users').doc(uid).update({
        'learningLanguages': languages,
      });
      debugPrint("Successfully updated languages for user $uid");
    } catch (e) {
      debugPrint("Error updating languages: $e");
      throw Exception("Could not update your languages. Please try again.");
    }
  }

  Future<void> updateUserScore(String uid, int points) async {
    try {
      await _firestore.collection('users').doc(uid).update({
        'totalScore': FieldValue.increment(points),
      });
    } catch (e) {
      debugPrint("Error updating user score: $e");
    }
  }

  /// Updates the user's profile picture URL in Firestore. **
  Future<void> updateUserProfilePicture(String uid, String url) async {
    try {
      await _firestore.collection('users').doc(uid).update({
        'profilePictureUrl': url,
      });
    } catch (e) {
      debugPrint("Error updating profile picture URL: $e");
    }
  }

  /// Fetches the list of learning languages for a specific user.
  Future<List<String>> getUserTargetLanguages(String uid) async {
    try {
      // 1. Fetch the specific user document.
      final userDoc = await _firestore.collection('users').doc(uid).get();

      // 2. Check if the document exists and has data.
      if (userDoc.exists && userDoc.data() != null) {
        // 3. Safely access the 'learningLanguages' field and cast it to a list of strings.
        final List<dynamic> languages = userDoc.data()!['learningLanguages'] ?? [];
        return languages.map((lang) => lang.toString()).toList();
      } else {
        // Return an empty list if the user document doesn't exist.
        return [];
      }
    } catch (e) {
      debugPrint("Error fetching user target languages: $e");
      // Re-throw a more specific error for the UI to handle.
      throw Exception("Could not fetch user languages.");
    }
  }
  /// Updates the user's language strength in Firestore.
  Future<void> updateUserLanguageStrength(String uid, LanguageStrength strength) async {
    await _firestore.collection('users').doc(uid).update({
      'languageStrength': strength.name,
    });
  }

  /// Updates the user's about area field in Firestore.
  Future<void> updateUserAbout(String uid, String about) async {
    await _firestore.collection('users').doc(uid).update({
      'about': about,
    });
  }

  /// Updates the user's daily reminder preference in Firestore.
  Future<void> updateDailyReminderPreference(String uid, bool isEnabled) async {
    await _firestore.collection('users').doc(uid).update({
      'isDailyReminderEnabled': isEnabled,
    });
  }

  /// Updates the user's location in Firestore.
  Future<void> updateUserLocation(String uid, String location) async {
    await _firestore.collection('users').doc(uid).update({
      'location': location,
    });
  }

  /// Updates the user's location sharing preference in Firestore.
  Future<void> updateLocationPreference(String uid, bool isEnabled) async {
    await _firestore.collection('users').doc(uid).update({
      'isLocationEnabled': isEnabled,
    });
  }

  /// Updates the user's subscription status in Firestore.
  Future<void> updateSubscriptionStatus(String uid, String status) async {
    try {
      await _firestore.collection('users').doc(uid).update({
        'subscriptionStatus': status,
      });
      debugPrint("Successfully updated subscription status to $status for user $uid");
    } catch (e) {
      debugPrint("Error updating subscription status: $e");
      throw Exception("Could not update subscription status.");
    }
  }

  /// ** NEW: Ensures a user document has discoverability and search keywords populated. **
  Future<void> ensureProfileConsistency(UserModel user) async {
    final Map<String, dynamic> updates = {};
    
    if (user.searchKeywords.isEmpty) {
      updates['searchKeywords'] = _generateSearchKeywords(user.displayName, user.email);
    }
    
    // Ensure the isLocationEnabled field exists in Firestore for existing users
    // If we don't do this, they won't show up in the 'isEqualTo: true' query
    // Note: This check uses the runtime value, so we check Firestore directly or 
    // rely on the fact that if it was missing, the model default is true.
    // However, to force the field into Firestore:
    await _firestore.collection('users').doc(user.uid).get().then((doc) {
      if (doc.exists && doc.data()!['isLocationEnabled'] == null) {
        updates['isLocationEnabled'] = true;
      }
    });

    if (updates.isNotEmpty) {
      await _firestore.collection('users').doc(user.uid).update(updates);
      debugPrint("Updated profile consistency for user: ${user.uid} -> $updates");
    }
  }

  /// ** DEPRECATED: Use ensureProfileConsistency instead **
  @Deprecated('Use ensureProfileConsistency instead')
  Future<void> ensureSearchKeywords(UserModel user) async {
    await ensureProfileConsistency(user);
  }

}