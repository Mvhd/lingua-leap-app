import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lingua_leap/features/auth/services/user_service.dart';
import 'package:lingua_leap/features/learning/services/learning_service.dart';
import 'package:lingua_leap/models/lesson_model.dart';
import 'package:lingua_leap/models/question_model.dart';
import 'package:lingua_leap/models/topic_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import '../../../../app/theme/theme.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../models/language_strength.dart';
import '../../../../models/user_model.dart';
import '../../../../services/language_service.dart';
import '../../../../services/tts_service.dart';
import '../../../../services/translation_service.dart';

class QuizScreen extends StatefulWidget {
  final String topicId;
  final LessonModel lesson;
  final TopicModel? topic; // Made optional for backward compatibility
  const QuizScreen({super.key, required this.topicId, required this.lesson, this.topic});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final LearningService _learningService = LearningService();
  final UserService _userService = UserService();
  final _languageService = LanguageService();

  late Future<List<QuestionModel>> _randomizedQuestionsFuture;
  int _currentQuestionIndex = 0;
  int _score = 0;
  String? _selectedAnswer;
  bool _isAnswered = false;
  List<QuestionModel>? _questions;
  UserModel? _currentUser;
  late final TextToSpeechService _ttsService = TextToSpeechService(languageService: _languageService);

  // New state variables for Resume functionality
  bool _showWelcomeBack = false;
  Map<String, dynamic>? _savedData;
  bool _isGenerating = false;
  TopicModel? _topic;
  bool _isFutureInitialized = false;

  @override
  void initState() {
    super.initState();
    _topic = widget.topic;
    if (_topic == null) {
      _loadTopic();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isFutureInitialized) {
      _randomizedQuestionsFuture = _initializeAndRandomizeQuestions();
      _isFutureInitialized = true;
    }
  }

  Future<void> _loadTopic() async {
    final topics = await _learningService.getTopicsOnce();
    if (mounted) {
      setState(() {
        _topic = topics.firstWhere((t) => t.id == widget.topicId);
      });
    }
  }

  // REPLICATED GENERATION LOGIC
  Future<String?> _showLanguageSelectorDialog() async {
    final String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return null;
    final l10n = AppLocalizations.of(context)!;
    return showShadDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (context) => ShadDialog(
        closeIcon: ShadIconButton.ghost(icon: Icon(LucideIcons.x),),
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.8),
        title: Text(l10n.selectLanguage),
        description: Text(l10n.selectLanguageForContent),
        child: SizedBox(
          width: double.maxFinite,
          child: FutureBuilder<List<String>>(
            future: _userService.getUserTargetLanguages(uid),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
              final languages = snapshot.data!;
              return ListView.builder(
                shrinkWrap: true,
                itemCount: languages.length,
                itemBuilder: (context, index) {
                  final lang = languages[index];
                  return ShadButton.ghost(
                    trailing: const Icon(Icons.arrow_forward_ios),
                    child: Text(lang),
                    onPressed: () => Navigator.of(context).pop(lang),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> _handleGenerateContent() async {
    if (_topic == null) return;
    final selectedLanguage = await _showLanguageSelectorDialog();
    if (selectedLanguage == null || !mounted) return;
    
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      final user = await _userService.getUserProfile(uid);
      if (mounted) setState(() => _currentUser = user);
    }

    if (_currentUser == null || _currentUser!.languageStrength == null) {
      if (mounted) {
        ShadToaster.of(context).show(ShadToast(
          description: Text(AppLocalizations.of(context)!.setLanguageLevelPrompt),
          backgroundColor: Colors.redAccent.shade100,
        ));
      }
      return;
    }

    setState(() => _isGenerating = true);
    
    try {
      if(!mounted) return;
      final String nativeLanguage = Localizations.localeOf(context).languageCode;
      final message = await _learningService.generateNewContentForTopic(
          topicId: _topic!.id,
          topicName: _topic!.title,
          language: selectedLanguage,
          languageStrength: _currentUser!.languageStrength!,
          nativeLanguage: nativeLanguage
      );

      if (mounted) {
        ShadToaster.of(context).show(ShadToast(
          description: Text(message[1]),
          backgroundColor: message[0] == true ? Colors.green.shade300 : Colors.amber.shade300,
        ));
        
        if (message[0] == true) {
          // Refresh questions
          setState(() {
            _randomizedQuestionsFuture = _fetchFreshQuestions();
            _isGenerating = false;
          });
        } else {
           setState(() => _isGenerating = false);
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isGenerating = false);
        ShadToaster.of(context).show(ShadToast(
          description: Text(e.toString()),
          backgroundColor: Colors.redAccent.shade100,
        ));
      }
    }
  }

  Future<List<QuestionModel>> _initializeAndRandomizeQuestions() async {
    // Capture context-dependent language code before any async gap
    final String currentLang = Localizations.localeOf(context).languageCode;
    
    final prefs = await SharedPreferences.getInstance();
    final progressKey = 'quiz_progress_${widget.topicId}_${widget.lesson.id}';
    final savedProgress = prefs.getString(progressKey);

    if (savedProgress != null) {
      try {
        final Map<String, dynamic> data = jsonDecode(savedProgress);
        final List<dynamic> questionsJson = data['questions'];
        final List<QuestionModel> loadedQuestions = questionsJson.map((q) => QuestionModel.fromJson(q)).toList();
        final String savedLang = data['lang'] ?? 'en';

        // --- Localization logic for resumed questions ---
        if (currentLang != savedLang) {
          final translationService = TranslationService();
          
          await Future.wait(loadedQuestions.map((q) async {
            String sourceText = q.originalQuestionText ?? q.questionText;
            
            // If going back to English, use original
            if (currentLang == 'en') {
               final index = loadedQuestions.indexOf(q);
               loadedQuestions[index] = QuestionModel(
                 id: q.id,
                 questionText: sourceText,
                 originalQuestionText: sourceText,
                 options: q.options,
                 correctAnswer: q.correctAnswer,
                 strength: q.strength,
               );
               return;
            }

            // Translate from original source to current device lang
            final translatedQuestion = await _translateAndPreserveQuotes(
              sourceText, 
              currentLang, 
              translationService,
            );
            
            final index = loadedQuestions.indexOf(q);
            loadedQuestions[index] = QuestionModel(
              id: q.id,
              questionText: translatedQuestion,
              originalQuestionText: sourceText,
              options: q.options,
              correctAnswer: q.correctAnswer,
              strength: q.strength,
            );
          }));
        }

        if (mounted) {
          setState(() {
            _savedData = data;
            _questions = loadedQuestions;
            _showWelcomeBack = true;
          });
        }
        return loadedQuestions;
      } catch (e) {
        debugPrint("Error loading saved quiz progress: $e");
      }
    }

    return _fetchFreshQuestions();
  }

  Future<List<QuestionModel>> _fetchFreshQuestions() async {
    // Capture current locale before async calls
    final String deviceLang = Localizations.localeOf(context).languageCode;
    
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      final user = await _userService.getUserProfile(uid);
      if (mounted) {
        setState(() {
          _currentUser = user;
        });
      }
    }
    final userStrength = _currentUser?.languageStrength ?? LanguageStrength.beginner;
    debugPrint("QUIZ: Fetching questions for topic=${widget.topicId}, lesson=${widget.lesson.id}, strength=${userStrength.name}");
    
    final allQuestions = await _learningService.getQuizQuestions(widget.topicId, widget.lesson.id, userStrength);
    debugPrint("QUIZ: Found ${allQuestions.length} questions in DB.");

    allQuestions.shuffle();
    final selectedQuestions = allQuestions.take(10).toList();
    debugPrint("QUIZ: Selected ${selectedQuestions.length} questions.");

    // --- Translation Logic ---
    
    // Only translate if device is not in English (assuming DB source is English)
    if (deviceLang != 'en' && selectedQuestions.isNotEmpty) {
      debugPrint("QUIZ: Translating questions to $deviceLang...");
      final translationService = TranslationService();
      
      await Future.wait(selectedQuestions.map((q) async {
        try {
          // Translate the whole question text directly as it comes from the server
          // Ensuring we preserve quotes around the learning content
          final translatedQuestion = await _translateAndPreserveQuotes(
            q.questionText, 
            deviceLang, 
            translationService
          );
          
          // Update the question object in memory
          final index = selectedQuestions.indexOf(q);
          selectedQuestions[index] = QuestionModel(
            id: q.id,
            questionText: translatedQuestion,
            originalQuestionText: q.questionText, // Preserve the DB source
            options: List.from(q.options),
            correctAnswer: q.correctAnswer,
            strength: q.strength,
          );
        } catch (e) {
          debugPrint("QUIZ ERROR: Translation failed for question ${q.id}: $e");
        }
      }));
    }
    
    _questions = selectedQuestions;
    _saveProgress(); // Save initial state
    return selectedQuestions;
  }

  /// Translates a sentence while ensuring that content originally in quotes
  /// is also translated but remains wrapped in quotes.
  Future<String> _translateAndPreserveQuotes(String text, String lang, TranslationService service) async {
    // 1. Identify quoted content (handles "..." or '...')
    // Using triple-quoted raw string to safely handle both quote types
    final regex = RegExp(r'''["']([^"']+)["']''');
    final match = regex.firstMatch(text);

    if (match == null) {
      // No quotes found, translate normally
      return service.translate(text, lang);
    }

    final originalFullText = text;
    final quotedContent = match.group(1)!;
    final quoteChar = originalFullText[match.start]; // Preserve original quote style

    // 2. Create a version of the sentence with a protected placeholder
    const placeholder = "__LEARNING_CONTENT__";
    final protectedSentence = originalFullText.replaceRange(match.start, match.end, placeholder);

    // 3. Translate both parts in parallel
    final results = await Future.wait([
      service.translate(protectedSentence, lang),
      service.translate(quotedContent, lang),
    ]);

    final translatedSentence = results[0];
    final translatedContent = results[1];

    // 4. Reconstruct the sentence, injecting the translated content back into quotes
    // Note: We use a simple replace because the placeholder is unique.
    return translatedSentence.replaceFirst(placeholder, '$quoteChar$translatedContent$quoteChar');
  }

  void _handleResume() {
    if (_savedData != null) {
      setState(() {
        _currentQuestionIndex = _savedData!['index'] ?? 0;
        _score = _savedData!['score'] ?? 0;
        _showWelcomeBack = false;
      });
    }
  }

  void _handleRestart() async {
    await _clearProgress();
    setState(() {
      _showWelcomeBack = false;
      _currentQuestionIndex = 0;
      _score = 0;
      _randomizedQuestionsFuture = _fetchFreshQuestions();
    });
  }

  Future<void> _saveProgress() async {
    if (_questions == null) return;
    final String currentLang = Localizations.localeOf(context).languageCode;
    
    final prefs = await SharedPreferences.getInstance();
    final progressKey = 'quiz_progress_${widget.topicId}_${widget.lesson.id}';
    
    final data = {
      'index': _currentQuestionIndex,
      'score': _score,
      'questions': _questions!.map((q) => q.toJson()).toList(),
      'lang': currentLang, // Store current language
    };
    
    await prefs.setString(progressKey, jsonEncode(data));
  }

  Future<void> _clearProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final progressKey = 'quiz_progress_${widget.topicId}_${widget.lesson.id}';
    await prefs.remove(progressKey);
  }

  void _submitAnswer(String answer, QuestionModel question) {
    final bool isCorrect = answer == question.correctAnswer;
    setState(() {
      _selectedAnswer = answer;
      _isAnswered = true;
      if (isCorrect) _score++;
    });

    _saveProgress(); // Save score after answering
    _showResultTeaser(isCorrect, question.correctAnswer);
  }

  void _showResultTeaser(bool isCorrect, String correctAnswer) {
    final l10n = AppLocalizations.of(context)!;
    final List<String> positiveMessages = [
      l10n.feedbackLegendary,
      l10n.feedbackSpotOn,
      l10n.feedbackBrilliant,
      l10n.feedbackPerfect,
      l10n.feedbackKeepItUp
    ];
    final List<String> negativeMessages = [
      l10n.feedbackNotQuite,
      l10n.feedbackOops,
      l10n.feedbackAlmostThere,
      l10n.feedbackKeepGoing,
      l10n.feedbackToughOne
    ];
    
    final message = isCorrect 
        ? positiveMessages[DateTime.now().millisecond % positiveMessages.length]
        : negativeMessages[DateTime.now().millisecond % negativeMessages.length];

    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (context) => PopScope(
        canPop: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
          decoration: BoxDecoration(
            color: isCorrect ? const Color(0xFFDCFCE7) : const Color(0xFFFEE2E2),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(40)),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 30, spreadRadius: 5)
            ],
            border: Border.all(
              color: isCorrect ? Colors.green.withValues(alpha: 0.2) : Colors.red.withValues(alpha: 0.2),
              width: 2
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isCorrect ? Colors.green.shade600 : Colors.red.shade600,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isCorrect ? Icons.check_rounded : Icons.priority_high_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                message,
                                style: TextStyle(
                                  color: isCorrect ? const Color(0xFF166534) : const Color(0xFF991B1B),
                                  fontWeight: FontWeight.w900,
                                  fontSize: 24,
                                ),
                              ),
                            ),
                            ShadIconButton.ghost(
                              icon: Icon(
                                Icons.volume_up_rounded,
                                color: isCorrect ? const Color(0xFF166534) : const Color(0xFF991B1B),
                                size: 24,
                              ),
                              onPressed: () => _ttsService.speak(correctAnswer, widget.lesson.language),
                            ),
                          ],
                        ),
                        if (!isCorrect)
                          Text(
                            l10n.correctAnswerLabel(correctAnswer),
                            style: TextStyle(
                              color: Colors.red.shade700,
                              fontWeight: FontWeight.w600,
                              fontSize: 15
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              ShadButton(
                width: double.infinity,
                size: ShadButtonSize.lg,
                onPressed: () {
                  Navigator.pop(context);
                  _proceedToNext();
                },
                child: Text(
                  isCorrect ? l10n.continueLabel : l10n.gotItLabel, 
                  style: const TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5)
                ),
              ),
              const SizedBox(height: 32)
            ],
          ),
        ),
      ),
    );
  }

  void _proceedToNext() {
    if (_currentQuestionIndex < (_questions?.length ?? 0) - 1) {
      setState(() {
        _currentQuestionIndex++;
        _selectedAnswer = null;
        _isAnswered = false;
      });
      _saveProgress(); // Save progress after moving to next
    } else {
      _showCompletionDialog();
    }
  }

  void _showCompletionDialog() {
    final int pointsEarned = _score * 10;
    final String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null && pointsEarned > 0) {
      _userService.updateUserScore(uid, pointsEarned);
    }
    
    _clearProgress(); // Clear progress as quiz is finished
    
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => CelebrationScreen(
          score: _score,
          total: _questions?.length ?? 0,
          points: pointsEarned,
          feedback: getFeedbackText(pointsEarned),
        ),
      ),
    );
  }

  String getFeedbackText(int points) {
    final l10n = AppLocalizations.of(context)!;
    if (points >= 90) return l10n.feedbackLegendary;
    if (points >= 70) return l10n.feedbackExcellent;
    if (points >= 50) return l10n.feedbackGreatJob;
    if (points >= 30) return l10n.feedbackKeepPracticing;
    return l10n.feedbackNiceEffort;
  }

  Widget _buildWelcomeBackScreen(ShadThemeData theme) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [theme.colorScheme.background, theme.colorScheme.primary.withValues(alpha: 0.05)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: AnimationLimiter(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: AnimationConfiguration.toStaggeredList(
                duration: const Duration(milliseconds: 600),
                childAnimationBuilder: (widget) => SlideAnimation(
                  verticalOffset: 50.0,
                  child: FadeInAnimation(child: widget),
                ),
                children: [
                  const Text("👋", style: TextStyle(fontSize: 80)),
                  const SizedBox(height: 24),
                  Text(
                    l10n.welcomeBack,
                    style: theme.textTheme.h1.copyWith(
                      color: AppTheme.accentColor,
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      l10n.resumeQuizDescription(widget.lesson.title),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.muted.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                  const SizedBox(height: 48),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Column(
                      children: [
                        ShadButton(
                          width: double.infinity,
                          size: ShadButtonSize.lg,
                          onPressed: _handleResume,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(l10n.continueQuiz, style: const TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.2)),
                          ),
                        ),
                        const SizedBox(height: 16),
                        ShadButton.outline(
                          width: double.infinity,
                          size: ShadButtonSize.lg,
                          onPressed: _handleRestart,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(l10n.startOver, style: const TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.2)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      )
    );
  }

  Color? _getTileColor(String option, QuestionModel question) {
    if (!_isAnswered) return null;
    if (option == question.correctAnswer) return Colors.green.withValues(alpha: 0.15);
    if (option == _selectedAnswer && option != question.correctAnswer) return Colors.red.withValues(alpha: 0.15);
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    if (_showWelcomeBack) {
      return _buildWelcomeBackScreen(theme);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lesson.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(12.0),
          child: FutureBuilder<List<QuestionModel>>(
            future: _randomizedQuestionsFuture,
            builder: (context, snapshot) {
              final totalQuestions = snapshot.data?.length ?? 0;
              final progress = totalQuestions > 0 ? (_currentQuestionIndex + 1) / totalQuestions : 0.0;
              return Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 10,
                    backgroundColor: theme.colorScheme.muted,
                    valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.accentColor),
                  ),
                ),
              );
            },
          ),
        ),
      ),
      body: FutureBuilder<List<QuestionModel>>(
        future: _randomizedQuestionsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting || _isGenerating) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(color: AppTheme.accentColor),
                  if (_isGenerating) ...[
                    const SizedBox(height: 20),
                    Text(l10n.generatingQuestions, style: theme.textTheme.muted),
                  ]
                ],
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, size: 64, color: Colors.red),
                    const SizedBox(height: 16),
                    Text("Error loading questions", style: theme.textTheme.h3),
                    const SizedBox(height: 8),
                    Text(snapshot.error.toString(), textAlign: TextAlign.center),
                    const SizedBox(height: 24),
                    ShadButton(onPressed: () => setState(() {
                      _randomizedQuestionsFuture = _initializeAndRandomizeQuestions();
                    }), child: const Text("Retry")),
                  ],
                ),
              ),
            );
          }
          
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(LucideIcons.scrollText, size: 64, color: theme.colorScheme.primary),
                    ),
                    const SizedBox(height: 32),
                    Text(
                      l10n.noQuestionsYet,
                      style: theme.textTheme.h2.copyWith(fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      l10n.noQuestionsFoundDescription,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.muted.copyWith(fontSize: 16),
                    ),
                    const SizedBox(height: 40),
                    ShadButton(
                      size: ShadButtonSize.lg,
                      onPressed: _handleGenerateContent,
                      child: Text(l10n.generateContent),
                    ),
                  ],
                ),
              ),
            );
          }

          _questions = snapshot.data!;
          final question = _questions![_currentQuestionIndex];

          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: AnimationLimiter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 24),
                  Text(
                    l10n.questionProgress(_currentQuestionIndex + 1, _questions!.length),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.muted.copyWith(
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.5,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    question.questionText,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.h3.copyWith(height: 1.3, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 32),
                  ...question.options.asMap().entries.map((entry) {
                    final index = entry.key;
                    final option = entry.value;
                    final bool isSelected = _selectedAnswer == option;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: AnimationConfiguration.staggeredList(
                        position: index,
                        duration: const Duration(milliseconds: 300),
                        child: SlideAnimation(
                          horizontalOffset: 50.0,
                          child: FadeInAnimation(
                            child: GestureDetector(
                              onTap: _isAnswered ? null : () => setState(() => _selectedAnswer = option),
                              child: ShadCard(
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                                backgroundColor: _getTileColor(option, question),
                                border: ShadBorder.all(
                                  color: isSelected 
                                    ? AppTheme.accentColor 
                                    : _isAnswered && option == question.correctAnswer
                                      ? Colors.green
                                      : theme.colorScheme.border,
                                  width: isSelected ? 2.5 : 1.5,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        option,
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                    ShadIconButton.ghost(
                                      icon: const Icon(Icons.volume_up_rounded, size: 22),
                                      onPressed: () => _ttsService.speak(option, widget.lesson.language),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: 24),
                  ShadButton(
                    width: double.infinity,
                    size: ShadButtonSize.lg,
                    onPressed: _selectedAnswer == null 
                        ? null 
                        : _isAnswered 
                            ? _proceedToNext 
                            : () => _submitAnswer(_selectedAnswer!, question),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(_isAnswered ? l10n.continueLabel : l10n.checkAnswer,
                          style: const TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.2)),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class CelebrationScreen extends StatelessWidget {
  final int score;
  final int total;
  final int points;
  final String feedback;

  const CelebrationScreen({
    super.key,
    required this.score,
    required this.total,
    required this.points,
    required this.feedback,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = ShadTheme.of(context);
    final accuracy = (score / total * 100).toInt();

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [theme.colorScheme.background, theme.colorScheme.primary.withValues(alpha: 0.05)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 40.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimationConfiguration.synchronized(
                    duration: const Duration(milliseconds: 1000),
                    child: const ScaleAnimation(
                      child: FadeInAnimation(child: Text("🎉", style: TextStyle(fontSize: 100))),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    feedback,
                    style: theme.textTheme.h1.copyWith(
                      color: AppTheme.accentColor, 
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.levelUpSuccess,
                    style: theme.textTheme.muted.copyWith(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 44),
                  Padding(
                    padding: const EdgeInsets.all(40),
                    child: Row(
                      children: [
                        Expanded(child: _buildStatCard(context, l10n.accuracy, "$accuracy%", Colors.blue.shade600)),
                        const SizedBox(width: 16),
                        Expanded(child: _buildStatCard(context, l10n.points, "+$points", Colors.orange.shade600)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 50),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 38),
                    child: ShadButton(
                      width: double.infinity,
                      size: ShadButtonSize.lg,
                      onPressed: () => Navigator.pop(context),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(l10n.continueLabel, style: const TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2.0)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String label, String value, Color color) {
    return ShadCard(
      padding: const EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: ShadTheme.of(context).textTheme.muted.copyWith(
              fontSize: 11,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.5
            )
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: color)
          ),
        ],
      ),
    );
  }
}
