import 'package:flutter_tts/flutter_tts.dart';
import 'package:lingua_leap/services/language_service.dart'; // Import your new service


class TextToSpeechService {
  final FlutterTts _flutterTts = FlutterTts();
  final LanguageService _languageService;

  TextToSpeechService({required LanguageService languageService})
      : _languageService = languageService;

  Future<void> speak(String text, String languageName) async {
    final String? languageCode = await _languageService.getLanguageCode(languageName);

    if (languageCode != null) {
      await _flutterTts.setLanguage(languageCode);
      await _flutterTts.setPitch(1.0);
      await _flutterTts.setSpeechRate(0.5);
      await _flutterTts.speak(text);
    }
  }
}

