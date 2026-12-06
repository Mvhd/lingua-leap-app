import 'package:cloud_firestore/cloud_firestore.dart';

class Language {
  final String name;
  final String code;
  final String flag;

  Language({required this.name, required this.code, required this.flag});

  factory Language.fromSnapshot(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Language(
      name: data['name'] ?? '',
      code: data['code'] ?? '',
      flag: data['flag'] ?? '',
    );
  }
}