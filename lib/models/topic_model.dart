import 'package:cloud_firestore/cloud_firestore.dart';

class TopicModel {
  final String id;
  final String title;
  final String subtitle;
  final String? titleKey;
  final String? subtitleKey;
  final String icon;
  final String color;
  final bool isDefault;
  final String? creatorId;

  TopicModel({
    required this.id,
    required this.title,
    required this.subtitle,
    this.titleKey,
    this.subtitleKey,
    required this.icon,
    required this.color,
    this.isDefault = false,
    this.creatorId,
  });

  factory TopicModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return TopicModel(
      id: doc.id,
      title: data['title'],
      subtitle: data['subtitle'],
      titleKey: data['titleKey'],
      subtitleKey: data['subtitleKey'],
      icon: data['icon'],
      color: data['color'],
      isDefault: data['isDefault'] ?? false,
      creatorId: data['creatorId'],
    );
  }

  bool get isPremium => !isDefault && creatorId != null;
}