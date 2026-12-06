import 'package:cloud_firestore/cloud_firestore.dart';

class QuestionModel {
  final String id;
  final String questionText;
  final String? originalQuestionText; // Added to store source English
  final List<String> options;
  final String correctAnswer;
  final String? transliterateCorrectAnswer;
  final String strength;

  QuestionModel({
    required this.id,
    required this.questionText,
    this.originalQuestionText,
    required this.options,
    required this.correctAnswer,
    this.transliterateCorrectAnswer,
    required this.strength,
  });

  factory QuestionModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return QuestionModel(
      id: doc.id,
      questionText: data['questionText'],
      originalQuestionText: data['questionText'], // Store source as original
      options: List<String>.from(data['options']),
      correctAnswer: data['correctAnswer'],
      transliterateCorrectAnswer: data['transliterateCorrectAnswer'],
      strength: data['strength'] ?? 'beginner',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'questionText': questionText,
      'originalQuestionText': originalQuestionText ?? questionText,
      'options': options,
      'correctAnswer': correctAnswer,
      'transliterateCorrectAnswer': transliterateCorrectAnswer,
      'strength': strength,
    };
  }

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json['id'],
      questionText: json['questionText'],
      originalQuestionText: json['originalQuestionText'] ?? json['questionText'],
      options: List<String>.from(json['options']),
      correctAnswer: json['correctAnswer'],
      transliterateCorrectAnswer: json['transliterateCorrectAnswer'],
      strength: json['strength'],
    );
  }
}