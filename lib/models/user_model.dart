import 'package:cloud_firestore/cloud_firestore.dart';
import 'language_strength.dart';

class UserModel {
  final String uid;
  final String email;
  final String displayName;
  final Timestamp createdAt;
  final String subscriptionStatus;
  final List<String> learningLanguages;
  final int totalScore;
  final String? fcmToken;
  final String? deviceLanguage;
  final List<String> activeGroupTopics;
  final String? profilePictureUrl;
  final String? about;
  final LanguageStrength? languageStrength;
  final bool isDailyReminderEnabled;
  final List<String> searchKeywords; // Lowercase tokens for flexible searching
  final String? location; // e.g. "US", "ES", "Nigeria"
  final bool isLocationEnabled; // ** NEW: Preference for global discovery **

  bool get isPremium => subscriptionStatus == 'premium';

  UserModel({
    required this.uid,
    required this.email,
    required this.displayName,
    required this.createdAt,
    this.subscriptionStatus = 'free', // Default value
    this.learningLanguages = const [], // Default to an empty list
    this.totalScore = 0,
    this.fcmToken,
    this.deviceLanguage,
    this.activeGroupTopics = const [],
    this.profilePictureUrl,
    this.about,
    this.languageStrength,
    this.isDailyReminderEnabled = true,
    this.searchKeywords = const [],
    this.location,
    this.isLocationEnabled = true, // Default to true
  });

  /// Converts the UserModel instance to a JSON map for Firestore.
  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'displayName': displayName,
      'createdAt': createdAt,
      'subscriptionStatus': subscriptionStatus,
      'learningLanguages': learningLanguages,
      'totalScore': totalScore,
      'fcmToken': fcmToken,
      'deviceLanguage': deviceLanguage,
      'activeGroupTopics': activeGroupTopics,
      'profilePictureUrl': profilePictureUrl,
      'about': about,
      'languageStrength': languageStrength?.name,
      'isDailyReminderEnabled': isDailyReminderEnabled,
      'searchKeywords': searchKeywords,
      'location': location,
      'isLocationEnabled': isLocationEnabled,
    };
  }

  factory UserModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return UserModel(
      uid: data['uid'],
      email: data['email'],
      displayName: data['displayName'],
      createdAt: data['createdAt'],
      subscriptionStatus: data['subscriptionStatus'] ?? 'free',
      // Ensure learningLanguages is read as a List of Strings
      learningLanguages: List<String>.from(data['learningLanguages'] ?? []),
      totalScore: data['totalScore'] ?? 0,
      fcmToken: data['fcmToken'],
      deviceLanguage: data['deviceLanguage'],
      activeGroupTopics: List<String>.from(data['activeGroupTopics'] ?? []),
      profilePictureUrl: data['profilePictureUrl'],
      about: data['about'],
      languageStrength: data['languageStrength'] != null
          ? LanguageStrength.values.firstWhere((e) => e.toString() == 'LanguageStrength.${data['languageStrength']}')
          : null,
      isDailyReminderEnabled: data['isDailyReminderEnabled'] ?? true,
      searchKeywords: List<String>.from(data['searchKeywords'] ?? []),
      location: data['location'],
      isLocationEnabled: data['isLocationEnabled'] ?? true,
    );
  }
}