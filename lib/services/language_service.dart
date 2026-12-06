import 'dart:ui' as ui;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:lingua_leap/models/language_model.dart';
import 'package:flutter/material.dart';

class LanguageService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<Language>> getSupportedLanguages() async {
    final snapshot = await _firestore.collection('supported_languages').get();
    return snapshot.docs.map((doc) => Language.fromSnapshot(doc)).toList();
  }

  Future<List<Locale>> getAllLanguages() async {
    try {
      final languages = await getSupportedLanguages();
      if (languages.isEmpty) {
        debugPrint('No supported languages found');
        return [const Locale('en')]; // fallback
      }
      return languages.map((lang) => Locale(lang.code)).toList();
    } catch (e, st) {
      debugPrint('Error fetching supported languages: $e');
      debugPrintStack(stackTrace: st);
      return [const Locale('en')]; // fallback
    }
  }


  Future<String?> getLanguageCode(String languageName) async {
    final languages = await getSupportedLanguages();
    for (final lang in languages) {
      if (lang.name == languageName) {
        return lang.code;
      }
    }
    return null;
    }

    Future<String?> getLanguageName() async {
      final languages = await getSupportedLanguages();
      for (final lang in languages) {
          return lang.name;
      }
      return null;
    }

    Future<String?> getDeviceLanguageCode() async {
      final String deviceLanguageCode = ui.PlatformDispatcher.instance.locale.languageCode;
      final String deviceCountryCode = ui.PlatformDispatcher.instance.locale.countryCode ?? '';
      return "$deviceLanguageCode-$deviceCountryCode";
    }

  }