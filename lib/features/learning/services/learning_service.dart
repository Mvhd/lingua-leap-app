import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lingua_leap/models/lesson_model.dart';
import 'package:lingua_leap/models/question_model.dart';
import 'package:lingua_leap/models/topic_model.dart';
import '../../../models/language_strength.dart';

class LearningService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseFunctions _functions = FirebaseFunctions.instanceFor(region: 'europe-west2');

  Future<List> generateNewContentForTopic({
    required String topicId,
    required String topicName,
    required String language,
    required String nativeLanguage,
    required LanguageStrength languageStrength,
  }) async {
    try {
      final callable = _functions.httpsCallable('generateTopicContent');
      final result = await callable.call<Map<String, dynamic>>({
        'topicId': topicId,
        'topicName': topicName,
        'language': language,
        'nativeLanguage': nativeLanguage,
        'languageStrength': languageStrength.name,
      });
      //print("Cloud Function message: ${result.data['message']}");
      var message = [
        result.data['success'] ?? false, 
        result.data['message'] ?? 'Content generation complete.'
      ];
      return message;
    } on FirebaseFunctionsException catch (e) {
      throw Exception(e.message ?? 'Failed to generate content.');
    } catch (e) {
      throw Exception('An unexpected error occurred.');
    }
  }

  // Fetches all learning topics for the Home Screen
  Stream<List<TopicModel>> getTopics(String? uid, bool isPremium) {
    debugPrint("FETCHING TOPICS: uid=$uid, isPremium=$isPremium");
    
    return _firestore
        .collection('learning_topics')
        .snapshots()
        .map((snapshot) {
      debugPrint("FETCHING TOPICS: Received ${snapshot.docs.length} documents from Firestore.");
      
      final allTopics = snapshot.docs.map((doc) {
        try {
          return TopicModel.fromSnapshot(doc);
        } catch (e) {
          debugPrint("FETCHING TOPICS: Error parsing doc ${doc.id}: $e");
          return null;
        }
      }).whereType<TopicModel>().toList();
      
      final filtered = allTopics.where((t) {
        final bool isSystem = t.isDefault || t.creatorId == null;
        final bool isMine = uid != null && t.creatorId == uid;

        if (isPremium) {
          // Premium users see system topics + topics they created
          return isSystem || isMine;
        } else {
          // Free users ONLY see system/default topics.
          return isSystem;
        }
      }).toList();

      debugPrint("FETCHING TOPICS: Returning ${filtered.length} filtered topics.");
      return filtered;
    }).handleError((error) {
      debugPrint("MATCHMAKING ERROR: Learning topics listener failed: $error");
      return <TopicModel>[];
    });
  }

  // Fetches all learning topics once for the Home Screen with filtering
  Future<List<TopicModel>> getTopicsOnce({String? uid, bool isPremium = false}) async {
    try {
      final snapshot = await _firestore.collection('learning_topics').get();
      final allTopics = snapshot.docs.map((doc) => TopicModel.fromSnapshot(doc)).toList();
      
      return allTopics.where((t) {
        final bool isSystem = t.isDefault || t.creatorId == null;
        final bool isMine = uid != null && t.creatorId == uid;

        if (isPremium) {
          // Premium users see system topics + topics they created
          return isSystem || isMine;
        } else {
          // Free users ONLY see system/default topics.
          return isSystem;
        }
      }).toList();
    } catch (e) {
      debugPrint("MATCHMAKING ERROR: getTopicsOnce failed: $e");
      return [];
    }
  }

  //create a function to submit topics for premium users
  Future<bool> submitTopicPremiumUsers(String topicId, Map<String, dynamic> topicData) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    try {
      await _firestore
          .collection('learning_topics')
          .doc(topicId)
          .set({
            ...topicData,
            'isDefault': false,
            'creatorId': uid,
            'lastGeneratedAt': FieldValue.serverTimestamp(),
          });
      return true;
    } catch (e) {
      debugPrint('Error: $e');
      return false;
    }
  }

  Future<List<LessonModel>> getGameLessonsForTopic(String topicId, String language) async {
    final snapshot = await _firestore
        .collection('learning_topics')
        .doc(topicId)
        .collection('lessons')
        .where('language', isEqualTo: language)
        .get();

    // Map Firestore documents to your model
    return snapshot.docs.map((doc) => LessonModel.fromSnapshot(doc)).toList();
  }

  // Fetches all lessons for a specific topic
  Stream<List<LessonModel>> getLessons(String topicId) {
    return _firestore
        .collection('learning_topics')
        .doc(topicId)
        .collection('lessons')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => LessonModel.fromSnapshot(doc)).toList();
    });
  }

  // Fetches all questions for a specific quiz
  Future<List<QuestionModel>> getQuizQuestions(String topicId, String lessonId, LanguageStrength strength) async {
    final snapshot = await _firestore
        .collection('learning_topics')
        .doc(topicId)
        .collection('lessons')
        .doc(lessonId)
        .collection('questions')
        .where('strength', isEqualTo: strength.name)
        .get();
    return snapshot.docs.map((doc) => QuestionModel.fromSnapshot(doc)).toList();
  }
 //insert limit here which is hardcoded to 10
  Future<List<Map<String, dynamic>>> getQuizQuestionsGames({
    String? topicId,
    String? lessonId,
    String? strength,
    String? groupCurrentLanguage, // e.g. "Spanish", "Arabic"
    int limit = 10,
  }) async {
    try {
      if (topicId == null) return [];

      //🔹Step 1: Define the fallback order
      final List<String> fallbackOrder = switch (strength) {
        "pro" => ['pro', 'intermediate', 'beginner'],
        "intermediate" => ['intermediate', 'beginner'],
        "beginner" => ['beginner'],
        _ => ['beginner'], // fallback default
      };

      List<QueryDocumentSnapshot<Map<String, dynamic>>> allDocs = [];

      //🔹Step 2: Try each strength level in fallback order
      for (final s in fallbackOrder) {
        if (lessonId != null) {
          // Fetch from specific lesson (we assume this lesson is already filtered by language in UI)
          final query = await _firestore
              .collection('learning_topics')
              .doc(topicId)
              .collection('lessons')
              .doc(lessonId)
              .collection('questions')
              .where('strength', isEqualTo: s)
              .get();
          if (query.docs.isNotEmpty) {
            allDocs = query.docs;
            debugPrint('✅ Found ${allDocs.length} questions at "$s" level for lesson $lessonId.');
            break;
          }
        } else {
          // Fetch from ALL lessons in the topic that match the group language
          final lessonsQuery = await _firestore
              .collection('learning_topics')
              .doc(topicId)
              .collection('lessons')
              .where('language', isEqualTo: groupCurrentLanguage)
              .get();
          
          for (var lessonDoc in lessonsQuery.docs) {
            final qQuery = await lessonDoc.reference
                .collection('questions')
                .where('strength', isEqualTo: s)
                .get();
            allDocs.addAll(qQuery.docs);
          }

          if (allDocs.isNotEmpty) {
            debugPrint('✅ Found ${allDocs.length} questions at "$s" level across relevant lessons in topic $topicId.');
            break;
          }
        }
        
        if (allDocs.isEmpty) {
          debugPrint('⚠️ No questions found for level "$s" in $groupCurrentLanguage. Trying next...');
        }
      }

      //🔹Step 3: Handle no matches at all (Still filter by language!)
      if (allDocs.isEmpty) {
        debugPrint('⚠️ No questions found with strength field. Fetching any questions for topic $topicId in $groupCurrentLanguage...');
        final lessonsQuery = await _firestore
            .collection('learning_topics')
            .doc(topicId)
            .collection('lessons')
            .where('language', isEqualTo: groupCurrentLanguage)
            .get();
        
        for (var lessonDoc in lessonsQuery.docs) {
          final qQuery = await lessonDoc.reference
              .collection('questions')
              .limit(limit)
              .get();
          allDocs.addAll(qQuery.docs);
        }
      }

      if (allDocs.isEmpty) {
        debugPrint('❌ No questions found for $groupCurrentLanguage in topic $topicId.');
        return [];
      }

      //🔹Step 4: Convert to prompt list
      List<Map<String, dynamic>> prompts = allDocs.map((doc) {
        final data = doc.data();
        return {
          'prompt': data['questionText'] ?? '',
          'translation': data['correctAnswer'] ?? '',
        };
      }).toList();

      //🔹Step 5: Shuffle and limit results
      prompts.shuffle(Random());
      if (prompts.length > limit) {
        prompts = prompts.sublist(0, limit);
      }

      return prompts;

    } catch (e) {
      debugPrint('🔥 Error fetching quiz questions: $e');
      return [];
    }
  }
}