import 'package:cloud_firestore/cloud_firestore.dart';

enum GameStatus { waiting, inProgress, finished, cancelled }

// Helper function to safely convert a String to a GameStatus enum.
GameStatus _gameStatusFromString(String? statusString) {
  return GameStatus.values.firstWhere(
    (e) => e.name == statusString,
    orElse: () => GameStatus.waiting, // Default to 'waiting' if the string is invalid or null.
  );
}

class GameModel {
  final String gameId;
  final String? groupId;
  final GameStatus status;
  final List<String> players; // List of player UIDs
  final Map<String, int> scores; // Map of UID to score
  final String currentPlayerId;
  final Timestamp createdAt;
  final Timestamp? turnStartTime; // Track when the current turn started
  final Timestamp? waitingStartTime; // Track when the current player became eligible to start
  final String currentPrompt; // e.g., "Hello"
  final String targetTranslation; // e.g., "Hola"
  final int questionCount; // Current question number
  final String? topic;
  final String? languageStrength;
  final String? currentLanguage;

  GameModel({
    required this.gameId,
    this.groupId,
    required this.status,
    required this.players,
    required this.scores,
    required this.currentPlayerId,
    required this.createdAt,
    this.turnStartTime,
    this.waitingStartTime,
    required this.currentPrompt,
    required this.targetTranslation,
    this.questionCount = 1,
    this.topic,
    this.languageStrength,
    this.currentLanguage,
  });

  factory GameModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    
    // Support both List<String> (UIDs) and List<Map> (full objects) for players
    List<String> playerIds = [];
    if (data['players'] is List) {
      for (var p in data['players']) {
        if (p is String) {
          playerIds.add(p);
        } else if (p is Map && p['uid'] != null) {
          playerIds.add(p['uid'].toString());
        }
      }
    }

    return GameModel(
      gameId: data['gameId'] ?? doc.id,
      groupId: data['groupId'],
      // Convert string from Firestore to enum safely
      status: _gameStatusFromString(data['status']),
      players: playerIds.isNotEmpty ? playerIds : List<String>.from(data['players'] ?? []),
      scores: Map<String, int>.from(data['scores'] ?? {}),
      currentPlayerId: data['currentPlayerId'] ?? (playerIds.isNotEmpty ? playerIds.first : ''),
      createdAt: data['createdAt'] is Timestamp ? data['createdAt'] : Timestamp.now(),
      turnStartTime: data['turnStartTime'] is Timestamp ? data['turnStartTime'] : null,
      waitingStartTime: data['waitingStartTime'] is Timestamp ? data['waitingStartTime'] : null,
      currentPrompt: data['currentPrompt'] ?? '',
      targetTranslation: data['targetTranslation'] ?? '',
      questionCount: data['questionCount'] ?? 1,
      topic: data['topicId'] ?? data['topic'],
      languageStrength: data['languageStrength'],
      currentLanguage: data['currentLanguage'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'gameId': gameId,
      'groupId': groupId,
      'status': status.name, // Store the enum's name as a string
      'players': players,
      'scores': scores,
      'currentPlayerId': currentPlayerId,
      'createdAt': createdAt,
      'turnStartTime': turnStartTime,
      'waitingStartTime': waitingStartTime,
      'currentPrompt': currentPrompt,
      'targetTranslation': targetTranslation,
      'questionCount': questionCount,
    };
  }
}
