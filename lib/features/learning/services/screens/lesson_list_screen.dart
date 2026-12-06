import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lingua_leap/custom_widgets/show_prompt.dart';
import 'package:lingua_leap/features/learning/services/learning_service.dart';
import 'package:lingua_leap/features/learning/services/screens/lesson_class_screen.dart';
import 'package:lingua_leap/features/learning/services/screens/quiz_screen.dart';
import 'package:lingua_leap/models/lesson_model.dart';
import 'package:lingua_leap/models/topic_model.dart';
import 'package:lingua_leap/utils/system_topic_localizer.dart';
import 'package:lingua_leap/utils/topic_localizer.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../../../../app/theme/theme.dart';
import '../../../../custom_widgets/loader.dart';
import '../../../../models/user_model.dart';
import '../../../auth/services/user_service.dart';
import '../../../../l10n/app_localizations.dart';

import '../../../../services/language_service.dart';

class LessonListScreen extends StatefulWidget {
  final TopicModel topic;
  const LessonListScreen({super.key, required this.topic});

  @override
  State<LessonListScreen> createState() => _LessonListScreenState();
}

class _LessonListScreenState extends State<LessonListScreen> {

  final LearningService _learningService = LearningService();
  final UserService _userService = UserService();
  UserModel? _currentUser;
  bool isLoader = false;
  String? loadingTopicId;
  String? _selectedLearningLanguage;
  List<String> _targetLanguages = [];

  @override
  void initState() {
    super.initState();
    _loadUserLanguages();
  }

  Future<void> _loadUserLanguages() async {
    final String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    final user = await _userService.getUserProfile(uid);
    if (mounted) {
      setState(() {
        _currentUser = user;
        _targetLanguages = user?.learningLanguages ?? [];
        if (_targetLanguages.isNotEmpty && _selectedLearningLanguage == null) {
          _selectedLearningLanguage = _targetLanguages.first;
        }
      });
    }
  }

  //Dialog to select a language for content generation **
  Future<String?> _showLanguageSelectorDialog() async {
    final String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return null;
    final l10n = AppLocalizations.of(context)!;
    
    return showShadDialog<String>(
      context: context,
      barrierDismissible: true,
      builder: (context) => ShadDialog(
        closeIcon: ShadIconButton.ghost(icon: Icon(LucideIcons.x),),
        removeBorderRadiusWhenTiny: false,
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
              if (languages.isEmpty) return Center(child: Text(l10n.noLanguagesSelected));

              return ListView.builder(
                shrinkWrap: true,
                itemCount: languages.length,
                itemBuilder: (context, index) {
                  final lang = languages[index];
                  return ShadButton.ghost(
                    trailing: const Icon(Icons.arrow_forward_ios, size: 14),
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

  //This method calls the language selector
  Future<void> _handleGenerateContent() async {
    // If we already have a selected language track, use it. 
    // Otherwise ask the user.
    String? selectedLanguage = _selectedLearningLanguage;
    
    if (selectedLanguage == null) {
      selectedLanguage = await _showLanguageSelectorDialog();
      if (selectedLanguage != null && mounted) {
        setState(() => _selectedLearningLanguage = selectedLanguage);
      }
    }
    
    if (selectedLanguage == null || !mounted) return;

    // Warning if same as device language
    final String deviceLang = Localizations.localeOf(context).languageCode;
    final String? selectedCode = await LanguageService().getLanguageCode(selectedLanguage);
    
    if (selectedCode != null && selectedCode == deviceLang) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        final proceed = await showShadDialog<bool>(
          context: context,
          builder: (context) => ShadDialog.alert(
            removeBorderRadiusWhenTiny: false,
            constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.8),
            title: Text(l10n.knownLanguageWarningTitle),
            description: Text(l10n.knownLanguageWarningDescription),
            actions: [
              ShadButton.outline(
                child: Text(l10n.cancel),
                onPressed: () => Navigator.of(context).pop(false),
              ),
              ShadButton(
                child: Text(l10n.proceed),
                onPressed: () => Navigator.of(context).pop(true),
              ),
            ],
          ),
        );
        if (proceed != true) return;
      }
    }
    if(!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    
    // Show loader
    setState(() => isLoader = true);
    showLoader(context);

    final uid = FirebaseAuth.instance.currentUser?.uid;
    UserModel? currentUser = _currentUser;
    if (uid != null) {
      currentUser = await _userService.getUserProfile(uid);
      if (mounted) setState(() => _currentUser = currentUser);
    }

    setState(() {
      loadingTopicId = widget.topic.id;
    });

    if (currentUser == null || currentUser.languageStrength == null) {
      if (mounted) {
        Navigator.of(context).pop(); // Close loader
        setState(() => isLoader = false);
        ShadToaster.of(context).show(ShadToast(
          description: Text(l10n.setLanguageLevelPrompt),
          backgroundColor: Colors.redAccent.shade100,
        ));
      }
      return;
    }

    try {
      // Use the localized name for the prompt so AI understands the context
      if(!mounted) return;
      final String localizedTopicName = SystemTopicLocalizer.getLocalizedTitle(context, widget.topic) ??
          TopicLocalizer.localizeTitle(context, widget.topic.titleKey, widget.topic.title);
      
      final String nativeLanguage = Localizations.localeOf(context).languageCode;

      final message = await _learningService.generateNewContentForTopic(
        topicId: widget.topic.id,
        topicName: localizedTopicName,
        language: selectedLanguage,
        nativeLanguage: nativeLanguage,
        languageStrength: currentUser.languageStrength!
      );

      if (mounted) {
        Navigator.of(context).pop(); // Close loader
        setState(() => isLoader = false);

        if (message[0] == true) {
          ShadToaster.of(context).show(ShadToast(
            description: Text(message[1]),
            backgroundColor: Colors.green.shade300,
          ));
        } else {
          ShowPromptPopup.show(
            context: context,
            title: l10n.messageTitle,
            message: message[1],
            confirmText: l10n.proceedToTopic,
            cancelText: ""
          );
        }
      }
    } catch (e) {
      if (mounted) {
        Navigator.of(context).pop(); // Close loader
        setState(() => isLoader = false);
        ShadToaster.of(context).show(ShadToast(
          description: Text(e.toString()),
          backgroundColor: Colors.redAccent.shade100,
        ));
      }
    } finally {
      if (mounted) {
        setState(() {
          loadingTopicId = null;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final LearningService learningService = LearningService();
    final l10n = AppLocalizations.of(context)!;
    
    final String localizedTitle = SystemTopicLocalizer.getLocalizedTitle(context, widget.topic) ??
        TopicLocalizer.localizeTitle(context, widget.topic.titleKey, widget.topic.title);

    return Scaffold(
      appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(localizedTitle, style: const TextStyle(fontSize: 16)),
              if (_selectedLearningLanguage != null)
                Text(_selectedLearningLanguage!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.normal, color: Colors.grey)),
            ],
          ),
              actions: [
                if (_targetLanguages.length > 1)
                  ShadSelect<String>(
                    minWidth: 80,
                    initialValue: _selectedLearningLanguage,
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    options: _targetLanguages.map((lang) => ShadOption(
                      value: lang,
                      child: Text(lang),
                    )).toList(),
                    selectedOptionBuilder: (context, value) => Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.translate, size: 14),
                        const SizedBox(width: 4),
                        Flexible(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(value.toUpperCase(), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ],
                    ),
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        setState(() {
                          _selectedLearningLanguage = newValue;
                        });
                        // Clear progress of current quizzes when switching tracks if needed? 
                        // Actually lessons stream will rebuild and show correct items.
                      }
                    },
                  ),
                SizedBox(width: 10,),
                Container(
                  margin: const EdgeInsets.only(right: 20),
                  child: ShadIconButton(
                      height: 30,
                      width: 30,
                      onPressed: (){
                        _handleGenerateContent();
                      },
                      icon: const Icon(Icons.refresh, size: 18,)
                  ),
                ),
              ],
      ),
      body: StreamBuilder<List<LessonModel>>(
        stream: learningService.getLessons(widget.topic.id),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          
          List<LessonModel> lessons = snapshot.data ?? [];
          debugPrint("FETCHED LESSONS: ${lessons.length} for topic ${widget.topic.id}");
          for (var l in lessons) {
            debugPrint("LESSON: id=${l.id}, title=${l.title}, language=${l.language}");
          }
          
          // Filter by selected language if applicable
          if (_selectedLearningLanguage != null) {
            final filterLang = _selectedLearningLanguage!.toLowerCase();
            debugPrint("FILTERING BY: $filterLang");
            lessons = lessons.where((l) => l.language.toLowerCase() == filterLang).toList();
            debugPrint("AFTER FILTER: ${lessons.length}");
          }

          if (lessons.isEmpty) {
            return Center(child: Container(
              constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(l10n.noLessonsAvailable, textAlign: TextAlign.center),
                  const SizedBox(height: 20),
                  ShadButton(
                    onPressed: _handleGenerateContent,
                    child: Text(l10n.generateContent),
                  ),
                ],
              ),
            ));
          }

          return ListView.builder(
            itemCount: lessons.length,
            itemBuilder: (context, index) {
              final lesson = lessons[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(lesson.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LessonClassScreen(
                                    topicId: widget.topic.id,
                                    lesson: lesson,
                                    topic: widget.topic,
                                  ),
                                ),
                              );
                            },
                            child: Text(l10n.proceedToClass.toUpperCase(), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.accentColor)),
                          ),
                          TextButton(
                            onPressed: () {
                              if (lesson.type == 'quiz') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => QuizScreen(
                                      topicId: widget.topic.id,
                                      lesson: lesson,
                                      topic: widget.topic,
                                    ),
                                  ),
                                );
                              }
                            },
                            child: Text(l10n.proceedToQuiz.toUpperCase(), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}