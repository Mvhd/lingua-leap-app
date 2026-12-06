import 'package:flutter/material.dart';
import 'package:lingua_leap/l10n/app_localizations.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:lingua_leap/features/learning/services/learning_service.dart';
import '../../../app/theme/theme.dart';

// A simple data class for predefined topics
class PredefinedTopic {
  final String title;
  final String subtitle;
  final String titleKey;
  final String subtitleKey;
  final IconData? icon;

  PredefinedTopic({
    required this.title,
    required this.subtitle,
    required this.titleKey,
    required this.subtitleKey,
    this.icon,
  });
}

// Category that holds multiple topics
class TopicCategory {
  final String category;
  final IconData icon;
  final Color color;
  final List<PredefinedTopic> topics;

  TopicCategory({
    required this.category,
    required this.topics,
    required this.icon,
    required this.color,
  });
}

class AddTopicScreen extends StatefulWidget {
  const AddTopicScreen({super.key});

  @override
  State<AddTopicScreen> createState() => _AddTopicScreenState();
}

class _AddTopicScreenState extends State<AddTopicScreen> {
  final TextEditingController _topicController = TextEditingController();
  final TextEditingController _subtitleController = TextEditingController();
  String _searchQuery = "";

  // Suggestions for common topics (Excluding system defaults: Family, Food, Greetings, School, Travel)
  List<TopicCategory> _getCategories() => [
    TopicCategory(
      category: "Daily Life",
      icon: LucideIcons.house,
      color: Colors.blue,
      topics: [
        PredefinedTopic(
          title: "Shopping & Groceries",
          subtitle: "Asking for prices, common items.",
          titleKey: 'shoppingGroceriesTitle',
          subtitleKey: 'shoppingGroceriesSubtitle',
          icon: LucideIcons.shoppingCart,
        ),
        PredefinedTopic(
          title: "Restaurant & Dining",
          subtitle: "Ordering food, talking to staff.",
          titleKey: 'restaurantDiningTitle',
          subtitleKey: 'restaurantDiningSubtitle',
          icon: LucideIcons.utensils,
        ),
      ],
    ),
    TopicCategory(
      category: "Travel",
      icon: LucideIcons.plane,
      color: Colors.orange,
      topics: [
        PredefinedTopic(
          title: "Driving & Traffic",
          subtitle: "Driving vehicle while obeying traffic signs.",
          titleKey: 'drivingTrafficTitle',
          subtitleKey: 'drivingTrafficSubtitle',
          icon: LucideIcons.car,
        ),
        PredefinedTopic(
          title: "At the Airport",
          subtitle: "Checking in, boarding, customs.",
          titleKey: 'atAirportTitle',
          subtitleKey: 'atAirportSubtitle',
          icon: LucideIcons.plane,
        ),
      ],
    ),
    TopicCategory(
      category: "Social",
      icon: LucideIcons.users,
      color: Colors.green,
      topics: [
        PredefinedTopic(
          title: "Weddings & Events",
          subtitle: "Attending weddings, parties and events.",
          titleKey: 'weddingsEventsTitle',
          subtitleKey: 'weddingsEventsSubtitle',
          icon: LucideIcons.partyPopper,
        ),
        PredefinedTopic(
          title: "Meeting New People",
          subtitle: "Introductions, greetings, small talk.",
          titleKey: 'meetingNewPeopleTitle',
          subtitleKey: 'meetingNewPeopleSubtitle',
          icon: LucideIcons.users,
        ),
      ],
    ),
    TopicCategory(
      category: "Finance",
      icon: LucideIcons.banknote,
      color: Colors.purple,
      topics: [
        PredefinedTopic(
          title: "Banking & Finance",
          subtitle: "Money market, checking, credit & debit",
          titleKey: 'bankingFinanceTitle',
          subtitleKey: 'bankingFinanceSubtitle',
          icon: LucideIcons.banknote,
        ),
        PredefinedTopic(
          title: "Insurance & Services",
          subtitle: "Insurance policies and premiums",
          titleKey: 'insuranceServicesTitle',
          subtitleKey: 'insuranceServicesSubtitle',
          icon: LucideIcons.shieldCheck,
        ),
      ],
    ),
    TopicCategory(
      category: "Health",
      icon: LucideIcons.heartPulse,
      color: Colors.red,
      topics: [
        PredefinedTopic(
          title: "Health & Fitness",
          subtitle: "Medical appointments, exercise routines",
          titleKey: 'healthFitnessTitle',
          subtitleKey: 'healthFitnessSubtitle',
          icon: LucideIcons.activity,
        ),
        PredefinedTopic(
          title: "Emergency Services",
          subtitle: "Ambulance, fire, police",
          titleKey: 'emergencyServicesTitle',
          subtitleKey: 'emergencyServicesSubtitle',
          icon: LucideIcons.ambulance,
        ),
      ],
    ),
  ];

  @override
  void dispose() {
    _topicController.dispose();
    _subtitleController.dispose();
    super.dispose();
  }

  void _submitTopic() async {
    final l10n = AppLocalizations.of(context)!;
    FocusScope.of(context).unfocus();
    final topicName = _topicController.text.trim();
    final topicSubtitle = _subtitleController.text.trim();

    if (topicName.isEmpty) {
      ShadToaster.of(context).show(
        ShadToast(
          description: Text(l10n.pleaseEnterTopicName),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (topicSubtitle.isEmpty) {
      ShadToaster.of(context).show(
        ShadToast(
          description: Text(l10n.pleaseEnterLearningGoal),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (topicSubtitle.length > 50) {
      ShadToaster.of(context).show(
        ShadToast(
          description: Text(l10n.learningGoalTooLong),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Try to find if it matches a predefined topic to get metadata
    PredefinedTopic? selectedPredefined;
    TopicCategory? selectedCategory;
    
    final categories = _getCategories();
    for (var cat in categories) {
      for (var t in cat.topics) {
        // Match against localized OR plain English
        if (_getLocalizedTitle(context, t) == topicName || t.title == topicName) {
          selectedPredefined = t;
          selectedCategory = cat;
          break;
        }
      }
      if (selectedPredefined != null) break;
    }

    final topicId = topicName.toLowerCase().replaceAll(RegExp(r'\s+'), '_');
    
    // Map icons to strings for database storage compatible with icon_mapper.dart
    String iconStr = 'pencilLine';
    final IconData? activeIcon = selectedPredefined?.icon ?? selectedCategory?.icon;

    if (activeIcon != null) {
      if (activeIcon == LucideIcons.house) {
        iconStr = 'house';
      } else if (activeIcon == LucideIcons.plane) {
        iconStr = 'plane';
      } else if (activeIcon == LucideIcons.users) {
        iconStr = 'users';
      } else if (activeIcon == LucideIcons.banknote) {
        iconStr = 'banknote';
      } else if (activeIcon == LucideIcons.heartPulse) {
        iconStr = 'heartPulse';
      } else if (activeIcon == LucideIcons.graduationCap) {
        iconStr = 'graduationCap';
      } else if (activeIcon == LucideIcons.shoppingCart) {
        iconStr = 'shoppingCart';
      } else if (activeIcon == LucideIcons.utensils) {
        iconStr = 'utensils';
      } else if (activeIcon == LucideIcons.car) {
        iconStr = 'car';
      } else if (activeIcon == LucideIcons.mapPin) {
        iconStr = 'mapPin';
      } else if (activeIcon == LucideIcons.partyPopper) {
        iconStr = 'partyPopper';
      } else if (activeIcon == LucideIcons.handshake) {
        iconStr = 'handshake';
      } else if (activeIcon == LucideIcons.heart) {
        iconStr = 'heart';
      } else if (activeIcon == LucideIcons.activity) {
        iconStr = 'activity';
      } else if (activeIcon == LucideIcons.ambulance) {
        iconStr = 'ambulance';
      } else if (activeIcon == LucideIcons.shieldCheck) {
        iconStr = 'shieldCheck';
      }
    }

    String colorStr = 'blue';
    if (selectedCategory != null) {
      if (selectedCategory.color == Colors.blue) {
        colorStr = 'blue';
      } else if (selectedCategory.color == Colors.orange) {
        colorStr = 'orange';
      } else if (selectedCategory.color == Colors.green) {
        colorStr = 'green';
      } else if (selectedCategory.color == Colors.purple) {
        colorStr = 'purple';
      } else if (selectedCategory.color == Colors.red) {
        colorStr = 'red';
      } else if (selectedCategory.color == Colors.indigo) {
        colorStr = 'indigo';
      }
    }

    final Map<String, dynamic> topicData = {
      'title': selectedPredefined?.title ?? topicName,
      'subtitle': selectedPredefined?.subtitle ?? topicSubtitle,
      'titleKey': selectedPredefined?.titleKey,
      'subtitleKey': selectedPredefined?.subtitleKey,
      'icon': iconStr,
      'color': colorStr,
    };

    final success = await LearningService().submitTopicPremiumUsers(topicId, topicData);

    if (success) {
      if(!mounted) return;
      ShadToaster.of(context).show(
        ShadToast(
          description: Text(l10n.topicCreatedSuccess(topicName)),
          backgroundColor: Colors.green,
        ),
      );
      if (mounted) Navigator.of(context).pop();
    } else {
      if(!mounted) return;
      ShadToaster.of(context).show(
        ShadToast(
          description: Text(l10n.failedToCreateTopic),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  String _getLocalizedTitle(BuildContext context, PredefinedTopic topic) {
    final l10n = AppLocalizations.of(context)!;
    switch (topic.titleKey) {
      case 'shoppingGroceriesTitle': return l10n.shoppingGroceriesTitle;
      case 'restaurantDiningTitle': return l10n.restaurantDiningTitle;
      case 'drivingTrafficTitle': return l10n.drivingTrafficTitle;
      case 'atAirportTitle': return l10n.atAirportTitle;
      case 'weddingsEventsTitle': return l10n.weddingsEventsTitle;
      case 'meetingNewPeopleTitle': return l10n.meetingNewPeopleTitle;
      case 'bankingFinanceTitle': return l10n.bankingFinanceTitle;
      case 'insuranceServicesTitle': return l10n.insuranceServicesTitle;
      case 'healthFitnessTitle': return l10n.healthFitnessTitle;
      case 'emergencyServicesTitle': return l10n.emergencyServicesTitle;
      default: return topic.title;
    }
  }

  String _getLocalizedSubtitle(BuildContext context, PredefinedTopic topic) {
    final l10n = AppLocalizations.of(context)!;
    switch (topic.subtitleKey) {
      case 'shoppingGroceriesSubtitle': return l10n.shoppingGroceriesSubtitle;
      case 'restaurantDiningSubtitle': return l10n.restaurantDiningSubtitle;
      case 'drivingTrafficSubtitle': return l10n.drivingTrafficSubtitle;
      case 'atAirportSubtitle': return l10n.atAirportSubtitle;
      case 'weddingsEventsSubtitle': return l10n.weddingsEventsSubtitle;
      case 'meetingNewPeopleSubtitle': return l10n.meetingNewPeopleSubtitle;
      case 'bankingFinanceSubtitle': return l10n.bankingFinanceSubtitle;
      case 'insuranceServicesSubtitle': return l10n.insuranceServicesSubtitle;
      case 'healthFitnessSubtitle': return l10n.healthFitnessSubtitle;
      case 'emergencyServicesSubtitle': return l10n.emergencyServicesSubtitle;
      default: return topic.subtitle;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final categories = _getCategories();

    final filteredCategories = categories.map((cat) {
      final filteredTopics = cat.topics
          .where((t) {
            final localizedTitle = _getLocalizedTitle(context, t);
            return localizedTitle.toLowerCase().contains(_searchQuery.toLowerCase()) || 
                   t.title.toLowerCase().contains(_searchQuery.toLowerCase());
          })
          .toList();
      return TopicCategory(
        category: cat.category,
        topics: filteredTopics,
        icon: cat.icon,
        color: cat.color,
      );
    }).where((cat) => cat.topics.isNotEmpty).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.createNewTopic, style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: AnimationLimiter(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: AnimationConfiguration.toStaggeredList(
              duration: const Duration(milliseconds: 375),
              childAnimationBuilder: (widget) => SlideAnimation(
                verticalOffset: 50.0,
                child: FadeInAnimation(child: widget),
              ),
              children: [
                // --- Custom Topic Input ---
                Text(
                  l10n.customLearning,
                  style: theme.textTheme.h3.copyWith(fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.customLearningSubtitle,
                  style: theme.textTheme.muted.copyWith(fontSize: 14),
                ),
                const SizedBox(height: 24),
                
                // Topic Name Field
                ShadInputFormField(
                  controller: _topicController,
                  placeholder: Text(l10n.topicNameHint),
                  label: Text(l10n.topicNameLabel),
                  leading: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Icon(LucideIcons.pencilLine, size: 18),
                  ),
                  decoration: ShadDecoration(
                    border: ShadBorder.all(radius: BorderRadius.circular(16)),
                  ),
                ),
                const SizedBox(height: 16),
                
                // Subtitle / Learning Goal Field
                ShadInputFormField(
                  controller: _subtitleController,
                  placeholder: Text(l10n.learningGoalHint),
                  label: Text(l10n.learningGoalLabel),
                  maxLength: 50,
                  leading: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Icon(LucideIcons.target, size: 18),
                  ),
                  decoration: ShadDecoration(
                    border: ShadBorder.all(radius: BorderRadius.circular(16)),
                  ),
                ),
                const SizedBox(height: 32),
                
                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(l10n.exploreSuggestions, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5, color: Colors.grey)),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),
                const SizedBox(height: 24),

                // --- Search Bar ---
                ShadInput(
                  onChanged: (value) => setState(() => _searchQuery = value),
                  placeholder: Text(l10n.searchTopics),
                  leading: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Icon(LucideIcons.search, size: 18),
                  ),
                  decoration: ShadDecoration(
                    border: ShadBorder.all(radius: BorderRadius.circular(16)),
                  ),
                ),
                const SizedBox(height: 24),

                // --- Predefined Topics Section ---
                ...filteredCategories.map((category) => _buildCategorySection(category)),
                const SizedBox(height: 100), // Space for FAB
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(
            colors: [AppTheme.accentColor, Colors.indigo],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: AppTheme.accentColor.withValues(alpha: 0.3),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: FloatingActionButton.extended(
          backgroundColor: Colors.transparent,
          elevation: 0,
          heroTag: 'add-topic-fab',
          onPressed: (){
            _submitTopic();
          },
          icon: const Icon(LucideIcons.plus, color: Colors.white),
          label: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(l10n.createTopicButton, style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2, color: Colors.white)),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildCategorySection(TopicCategory category) {
    final theme = ShadTheme.of(context);
    final l10n = AppLocalizations.of(context)!;

    final Map<String, String> localizedCategories = {
      "Daily Life": l10n.dailyLife,
      "Travel": l10n.travel,
      "Social": l10n.social,
      "Finance": l10n.finance,
      "Health": l10n.health,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: category.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(category.icon, color: category.color, size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                localizedCategories[category.category] ?? category.category,
                style: theme.textTheme.h4.copyWith(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ],
          ),
        ),
        ...category.topics.map((topic) => Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: GestureDetector(
            onTap: () {
              setState(() {
                _topicController.text = _getLocalizedTitle(context, topic);
                _subtitleController.text = _getLocalizedSubtitle(context, topic);
              });
              // Visual feedback
              ShadToaster.of(context).show(
                ShadToast(
                  description: Text(l10n.topicSelected(_getLocalizedTitle(context, topic))),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
            child: ShadCard(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_getLocalizedTitle(context, topic), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 4),
                        Text(_getLocalizedSubtitle(context, topic), style: theme.textTheme.muted.copyWith(fontSize: 12)),
                      ],
                    ),
                  ),
                  Icon(LucideIcons.chevronRight, color: theme.colorScheme.mutedForeground, size: 16),
                ],
              ),
            ),
          ),
        )),
        const SizedBox(height: 16),
      ],
    );
  }
}
