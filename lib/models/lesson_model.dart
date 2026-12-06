import 'package:cloud_firestore/cloud_firestore.dart';

class LessonModel {
  final String id;
  final String title;
  final String type;
  final String language;
  //final String targetLanguage;

  LessonModel({
    required this.id,
    required this.title,
    required this.type,
    required this.language,
    //required this.targetLanguage,
  });

  factory LessonModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return LessonModel(
        id: doc.id,
        title: data['title'],
        type: data['type'],
        language: data['language'] ?? 'English',
       // targetLanguage: data['targetLanguage'] ?? 'Spanish',
    );
  }
}