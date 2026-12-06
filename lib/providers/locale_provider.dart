import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/language_service.dart';

class LocaleProvider with ChangeNotifier {
  Locale _locale = const Locale('en');

  Locale get locale => _locale;
  
  // These are the locales that actually have translations in the app
  List<Locale> get supportedLocales => [
    const Locale('en'),
    const Locale('es'),
    const Locale('fr'),
    const Locale('ar'),
    const Locale('de'),
    const Locale('it'),
    const Locale('ha'),
    const Locale('ig'),
    const Locale('ja'),
    const Locale('ko'),
    const Locale('zh'),
    const Locale('pt'),
    const Locale('ru'),
    const Locale('yo'),
    const Locale('sw'),
    const Locale('zu'),
    const Locale('ak'),
    const Locale('fa'),
    const Locale('ur'),
    const Locale('hi'),
    const Locale('la'),
    const Locale('sv'),
    const Locale('pl'),
    const Locale('nl'),
    const Locale('uk'),
    const Locale('da'),
    const Locale('hu'),
    const Locale('ug'),
  ];

  LocaleProvider() {
    _loadLocale();
  }

  Future<void> _loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString('languageCode');
    if (code != null) {
      _locale = Locale(code);
    } else {
      // If no language is saved, use the device language if supported
      final systemLocale = PlatformDispatcher.instance.locale;
      if (supportedLocales.any((l) => l.languageCode == systemLocale.languageCode)) {
        _locale = systemLocale;
      }
    }
    notifyListeners();
  }

  Future<void> setLocale(Locale locale) async {
    _locale = locale;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('languageCode', locale.languageCode);
    
    // Update deviceLanguage in Firestore if user is logged in
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      FirebaseFirestore.instance.collection('users').doc(user.uid).update({
        'deviceLanguage': locale.languageCode,
      }).catchError((e) => debugPrint("Error updating deviceLanguage: $e"));
    }
    
    notifyListeners();
  }
}

class L10n {
  static const all = [
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('ar'),
    Locale('de'),
    Locale('it'),
    Locale('ha'),
    Locale('ig'),
    Locale('ja'),
    Locale('ko'),
    Locale('zh'),
    Locale('pt'),
    Locale('ru'),
    Locale('yo'),
    Locale('sw'),
    Locale('zu'),
    Locale('ak'),
    Locale('fa'),
    Locale('ur'),
    Locale('hi'),
    Locale('la'),
    Locale('sv'),
    Locale('pl'),
    Locale('nl'),
    Locale('uk'),
    Locale('da'),
    Locale('hu'),
    Locale('ug'),
  ];
}

class LocaleProvider1 extends ChangeNotifier {
  Locale? _locale;
  List<Locale> _supportedLocales = [];
  final LanguageService _languageService = LanguageService();

  Locale? get locale => _locale;
  List<Locale> get supportedLocales => _supportedLocales;

  Future<void> initialize() async {
    await _loadLocale();
    await _loadSupportedLocales();
  }

  Future<void> _loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString('languageCode');
    if (code != null) {
      _locale = Locale(code);
    } else {
      final systemLocale = PlatformDispatcher.instance.locale;
      _locale = systemLocale;
    }
  }

  Future<void> _loadSupportedLocales() async {
    _supportedLocales = await _languageService.getAllLanguages();
    notifyListeners();
  }

  Future<void> setLocale(Locale locale) async {
    _locale = locale;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('languageCode', locale.languageCode);
    
    // Update deviceLanguage in Firestore if user is logged in
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      FirebaseFirestore.instance.collection('users').doc(user.uid).update({
        'deviceLanguage': locale.languageCode,
      }).catchError((e) => debugPrint("Error updating deviceLanguage: $e"));
    }

    notifyListeners();
  }

  Future<void> clearLocale() async {
    _locale = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('languageCode');
    notifyListeners();
  }
}

