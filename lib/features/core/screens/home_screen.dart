import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:lingua_leap/custom_widgets/translated_text.dart';
import 'package:lingua_leap/features/core/screens/profile_screen.dart';
import 'package:lingua_leap/features/learning/services/learning_service.dart';
import 'package:lingua_leap/models/topic_model.dart';
import 'package:lingua_leap/utils/icon_mapper.dart';
import 'package:lingua_leap/utils/system_topic_localizer.dart';
import 'package:lingua_leap/utils/topic_localizer.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../../../app/theme/theme.dart';
import '../../../models/language_strength.dart';
import '../../../models/user_model.dart';
import '../../learning/services/screens/lesson_list_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:lingua_leap/features/auth/services/user_service.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../../l10n/app_localizations.dart';
import '../../monetization/screens/paywall_screen.dart';
import '../../notifications/screens/notifications_screen.dart';
import 'settings_screen.dart';
import 'add_topic_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

enum NotificationAction{missedTopic, missedChat}

class _HomeScreenState extends State<HomeScreen> {
  final UserService _userService = UserService();
  UserModel? _currentUser;
  final ScrollController scrollController = ScrollController();
  final LearningService _learningService = LearningService();
  bool isPremium = false; // Changed from hardcoded true

  @override
  void initState() {
    super.initState();
    _loadCurrentUser();
  }

  @override
  void dispose() {
    scrollController.dispose(); // Dispose the controller
    super.dispose();
  }

  // Stream for unread notification count **
  Stream<int> _getUnreadNotificationCount() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return Stream.value(0);
    return FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('notifications')
        .where('isRead', isEqualTo: false)
        .snapshots()
        .map((snapshot) => snapshot.docs.length);
  }

  void _loadCurrentUser() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      final user = await _userService.getUserProfile(uid);
      if (mounted) {
        setState(() {
          _currentUser = user;
          isPremium = user?.subscriptionStatus == 'premium';
        });
        if (user != null) {
          _userService.ensureProfileConsistency(user);
        }
        _promptForLanguageStrength();
      }
    }
  }

  void _promptForLanguageStrength() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_currentUser != null && _currentUser!.languageStrength == null) {
        _showLanguageStrengthDialog();
     }
    });
  }

  // This dialog can be reused by the ProfileScreen
  void _showLanguageStrengthDialog() {
    final l10n = AppLocalizations.of(context)!;
    showShadDialog(
      context: context,
      barrierDismissible: false,
      builder: (cxt) => ShadDialog(
        closeIcon: ShadIconButton.ghost(
          enabled: false,
          padding: EdgeInsets.all(0),
          icon: Icon(LucideIcons.x),iconSize: 0,
        ),
        padding: EdgeInsets.all(30),
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.8),
        removeBorderRadiusWhenTiny: false,
        title: Text(l10n.selectLanguageLevel),
        description: !isPremium ? Text(l10n.freeUserLevelLock) : null,
        child: SingleChildScrollView(
          child: Column(
            spacing: 5,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: LanguageStrength.values.map((strength) {
              final bool isDisabled = !isPremium && strength != LanguageStrength.beginner;

              return GestureDetector(
                onTap: isDisabled ? () {
                  Navigator.of(context).pop();
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const PaywallScreen()));
                } : () async {
                  await _userService.updateUserLanguageStrength(_currentUser!.uid, strength);
                  _loadCurrentUser(); // Refresh user data
                  if(!mounted) return;
                  Navigator.of(context).pop();
                },
                child: ShadCard(
                  width: MediaQuery.sizeOf(context).width,
                  padding: EdgeInsets.all(10),
                  backgroundColor: isDisabled ? Colors.grey.withValues(alpha: 0.1) : null,
                  title: Row(
                    children: [
                      Text(strength.name[0].toUpperCase() + strength.name.substring(1),
                        style: TextStyle(
                          fontSize: 16,
                          color: isDisabled ? Colors.grey : null,
                        )
                      ),
                      if (isDisabled) ...[
                        const Spacer(),
                        const Icon(LucideIcons.lock, size: 16, color: Colors.grey),
                      ]
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  void _showNoLearningLanguageWarning(BuildContext context, UserModel user) {
    final l10n = AppLocalizations.of(context)!;
    showShadDialog(
      context: context,
      builder: (context) => ShadDialog(
        removeBorderRadiusWhenTiny: false,
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.9),
        title: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(LucideIcons.globe, color: Colors.green, size: 32),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.noLearningLanguageTitle,
              style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        description: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: ShadTheme.of(context).colorScheme.muted.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              l10n.noLearningLanguageMessage,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade700, height: 1.4),
            ),
          ),
        ),
        actions: [
          ShadButton.outline(
            child: Text(l10n.cancel),
            onPressed: () => Navigator.of(context).pop(),
          ),
          ShadButton(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(LucideIcons.settings, size: 16),
                const SizedBox(width: 6),
                Text(l10n.goToSettings, style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SettingsScreen(user: user)),
              ).then((_) => _loadCurrentUser());
            },
          ),
        ],
      ),
    );
  }

  void _showTopicDialog(BuildContext context, UserModel? currentUser, TopicModel topic) {
    if (currentUser == null) return;

    if (currentUser.learningLanguages.isEmpty) {
      _showNoLearningLanguageWarning(context, currentUser);
      return;
    }

    final bool isTopicActive = currentUser.activeGroupTopics.contains(topic.id);

    if (isTopicActive) {
      _showDeactivationDialog(context, currentUser, topic);
    } else {
      _showActivationDialog(context, currentUser, topic);
    }
  }

  // Dialog for deactivating an already active topic **
  void _showDeactivationDialog(BuildContext context, UserModel? currentUser, TopicModel topic) {
    final String? uid = FirebaseAuth.instance.currentUser?.uid;
    final l10n = AppLocalizations.of(context)!;
    final topicTitle = SystemTopicLocalizer.getLocalizedTitle(context, topic) ??
        TopicLocalizer.localizeTitle(context, topic.titleKey, topic.title);

    showShadDialog(
      context: context,
      builder: (context) => ShadDialog(
        removeBorderRadiusWhenTiny: false,
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.92),
        title: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(LucideIcons.bookCheck, color: Colors.green, size: 32),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.green.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                l10n.alreadyStudying.toUpperCase(),
                style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Colors.green, letterSpacing: 0.8),
              ),
            ),
            const SizedBox(height: 8),
            TranslatedText(
              topicTitle,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
              skipTranslation: true,
            ),
          ],
        ),
        description: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
          child: Text(
            l10n.howToProceed,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 16),
            _buildDialogOption(
              context: context,
              icon: LucideIcons.circlePlay,
              title: l10n.resumeLessons,
              subtitle: l10n.resumeLessonsSubtitle,
              color: Colors.blue,
              onTap: () {
                if (uid != null) {
                  _userService.addActiveGroupTopic(uid, topic.id);
                  _loadCurrentUser();
                }
                Navigator.of(context).pop();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LessonListScreen(topic: topic)),
                );
              },
            ),
            const SizedBox(height: 12),
            _buildDialogOption(
              context: context,
              icon: LucideIcons.archive,
              title: l10n.deactivateTopic,
              subtitle: l10n.deactivateTopicSubtitle,
              color: Colors.redAccent,
              onTap: () {
                showShadDialog(
                  context: context,
                  builder: (confirmContext) => ShadDialog.alert(
                    constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.9),
                    title: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.red.withValues(alpha: 0.12),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(LucideIcons.alertTriangle, color: Colors.red, size: 28),
                        ),
                        const SizedBox(height: 12),
                        Text(l10n.areYouSure, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                      ],
                    ),
                    description: Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        l10n.removeTopicConfirm(topicTitle),
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
                      ),
                    ),
                    actions: [
                      ShadButton.outline(
                        child: Text(l10n.cancel),
                        onPressed: () => Navigator.of(confirmContext).pop(),
                      ),
                      ShadButton.destructive(
                        child: Text(l10n.deactivate),
                        onPressed: () {
                          if (currentUser != null) {
                            _userService.removeActiveGroupTopic(
                                currentUser.uid, topic.id);
                            _loadCurrentUser();
                          }
                          Navigator.of(confirmContext).pop();
                          Navigator.of(context).pop();

                          ShadToaster.of(context).show(ShadToast(
                            description: Text(l10n.topicDeactivated(topicTitle)),
                            backgroundColor: Colors.redAccent.shade100,
                          ));
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            ShadButton.ghost(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.maybeLater),
            ),
          ],
        ),
      ),
    );
  }

  // Senior Designer Polished Activation Dialog **
  void _showActivationDialog(BuildContext context, UserModel? currentUser, TopicModel topic) {
    final String? uid = FirebaseAuth.instance.currentUser?.uid;
    final l10n = AppLocalizations.of(context)!;
    final topicTitle = SystemTopicLocalizer.getLocalizedTitle(context, topic) ??
        TopicLocalizer.localizeTitle(context, topic.titleKey, topic.title);

    showShadDialog(
      context: context,
      builder: (context) => ShadDialog(
        removeBorderRadiusWhenTiny: false,
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.92),
        title: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.indigo.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(LucideIcons.sparkles, color: Colors.indigo, size: 32),
            ),
            const SizedBox(height: 12),
            Text(
              l10n.startLearning,
              style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.accentColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.accentColor.withValues(alpha: 0.2)),
              ),
              child: TranslatedText(
                topicTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppTheme.accentColor),
                skipTranslation: SystemTopicLocalizer.getLocalizedTitle(context, topic) != null ||
                    TopicLocalizer.shouldSkipAI(topic.titleKey, topic.title),
              ),
            ),
          ],
        ),
        description: Padding(
          padding: const EdgeInsets.only(top: 8.0, left: 16, right: 16),
          child: Text(
            l10n.chooseExperience,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 16),
            _buildDialogOption(
              context: context,
              icon: LucideIcons.user,
              title: l10n.soloJourney,
              subtitle: l10n.soloJourneySubtitle,
              color: Colors.orange,
              onTap: () {
                if (uid != null) {
                  _userService.addActiveGroupTopic(uid, topic.id);
                  _loadCurrentUser();
                }
                Navigator.of(context).pop();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LessonListScreen(topic: topic)),
                );
              },
            ),
            const SizedBox(height: 12),
            _buildDialogOption(
              context: context,
              icon: LucideIcons.users,
              title: l10n.groupChallenge,
              subtitle: l10n.groupChallengeSubtitle,
              color: Colors.green,
              onTap: () {
                if (uid != null) {
                  _userService.addActiveGroupTopic(uid, topic.id);
                  _loadCurrentUser();
                }
                Navigator.of(context).pop();
                ShadToaster.of(context).show(ShadToast(
                  description: Text(l10n.addedToGroupStudy(topicTitle)),
                  backgroundColor: Colors.green.shade100,
                ));
              },
            ),
            const SizedBox(height: 12),
            _buildDialogOption(
              context: context,
              icon: LucideIcons.zap,
              title: l10n.fullImmersion,
              subtitle: l10n.fullImmersionSubtitle,
              color: Colors.indigo,
              isRecommended: true,
              onTap: () {
                if (uid != null) {
                  _userService.addActiveGroupTopic(uid, topic.id);
                  _loadCurrentUser();
                }
                Navigator.of(context).pop();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LessonListScreen(topic: topic)),
                );
              },
            ),
            const SizedBox(height: 16),
            ShadButton.ghost(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.notNow),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDialogOption({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
    bool isRecommended = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: ShadTheme.of(context).colorScheme.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isRecommended
                ? color.withValues(alpha: 0.5)
                : ShadTheme.of(context).colorScheme.border.withValues(alpha: 0.6),
            width: isRecommended ? 1.5 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ),
                      if (isRecommended) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            AppLocalizations.of(context)!.recommended.toUpperCase(),
                            style: TextStyle(
                              color: color,
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              LucideIcons.chevronRight,
              color: Colors.grey.shade400,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }

  void _showContextMenu(BuildContext cxt, Offset longPressPosition) async {
    final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
    final RelativeRect position = RelativeRect.fromRect(
      Rect.fromLTWH(MediaQuery.sizeOf(context).width, 0, 0, 0),
      Offset.fromDirection(1.0, -100) & overlay.size,
    );

    final List<PopupMenuEntry<NotificationAction>> items = [];

    //Option to add speak
    items.add(
      PopupMenuItem<NotificationAction>(
        value: NotificationAction.missedTopic,
        child: Material(
          color: Colors.transparent,
          child: ListTile(
            leading: const Icon(Icons.mic_off_sharp),
            title: Text(AppLocalizations.of(context)!.missedTopics),
          ),
        ),
      ),
    );

    // Option to Reply
    items.add(
      PopupMenuItem<NotificationAction>(
        value: NotificationAction.missedChat,
        child: Material(
          color: Colors.transparent,
          child: ListTile(
            leading: const Icon(Icons.move_to_inbox_sharp),
            title: Text(AppLocalizations.of(context)!.missedMessages),
          ),
        ),
      ),
    );

    final NotificationAction? selectedAction = await showMenu<NotificationAction>(
      context: context,
      position: position,
      items: items,
      elevation: 8.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)), // Optional styling
    );

    // Handle the selected action
    if (selectedAction != null) {
      //final l10n = AppLocalizations.of(context)!;
      switch (selectedAction) {
        case NotificationAction.missedTopic:
          if (!mounted) return;
          final int missedMessages = 2;
          Navigator.push(
            context,
            MaterialPageRoute(builder: (cxt) => NotificationsScreen(missedMessages: missedMessages,)),
          );
          break;
        case NotificationAction.missedChat:
          if (!mounted) return;
          final int missedMessages = 1;
          Navigator.push(
            context,
            MaterialPageRoute(builder: (cxt) => NotificationsScreen(missedMessages: missedMessages,)),
          );
          break;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
   // final LearningService learningService = LearningService();
    final uid = FirebaseAuth.instance.currentUser?.uid;
    final l10n = AppLocalizations.of(context)!;

    if (uid == null || _currentUser == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final bool currentIsPremium = _currentUser!.subscriptionStatus == 'premium';

    return Scaffold(
      appBar: AppBar(
          toolbarHeight: 80,
          leadingWidth: MediaQuery.of(context).size.width * 0.7,
          leading: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              ).then((_) {
                if (!mounted) return;
                setState(() {
                  _loadCurrentUser();
                });
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(left: 16.0, top: 8.0, bottom: 8.0),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                    backgroundImage: _currentUser!.profilePictureUrl != null
                        ? NetworkImage(_currentUser!.profilePictureUrl!) as ImageProvider
                        : null,
                    child: _currentUser!.profilePictureUrl == null
                        ? Icon(
                      Icons.person,
                      size: 30,
                      color: Theme.of(context).colorScheme.primary,
                    )
                        : null,
                  ),
                  const SizedBox(width: 12),
                  Expanded( // Use Expanded to prevent overflow
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.welcomeBackGreeting,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey.shade600),
                          overflow: TextOverflow.ellipsis,
                        ),
                          Text(
                          _currentUser!.displayName,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            // You can add other actions here if needed
            StreamBuilder<int>(
              stream: _getUnreadNotificationCount(),
              builder: (context, snapshot) {
                final count = snapshot.data ?? 0;
                return Container(
                  margin: const EdgeInsets.only(right: 16.0),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [

                      IconButton(
                        icon: const Icon(Icons.notifications_none, size: 28),
                        onPressed: () {
                          _showContextMenu(context, Offset.zero);
                        },
                      ),

                      if (count > 0)
                        Positioned(
                          right: 4,
                          top: 4,
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            constraints: const BoxConstraints(
                              minWidth: 18,
                              minHeight: 18,
                            ),
                            child: Center(
                              child: Text(
                                '$count',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 8,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              }
            ),
          ],
        ),
        floatingActionButton: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            gradient: const LinearGradient(
              colors: [AppTheme.primaryColor, Colors.indigo],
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
            heroTag: 'home-fab',
            backgroundColor: Colors.transparent,
            elevation: 0,
            onPressed: () {
              if (isPremium) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AddTopicScreen()),
                );
              } else {
                // User is on the free plan and has reached their limit
                if (mounted) {
                  showDialog(
                    context: context,
                    builder: (context) => ShadDialog(
                      removeBorderRadiusWhenTiny: false,
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.sizeOf(context).width * 0.8,
                        maxHeight: MediaQuery.sizeOf(context).height * 0.8,
                      ),
                      title: Text(l10n.upgradeToPremium),
                      description: Text(l10n.freeUserTopicLimit),
                      actions: [
                        ShadButton(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(l10n.cancel),
                          ),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                        ShadButton(
                          gradient: const LinearGradient(colors: [
                            AppTheme.accentColor,
                            Colors.indigo,
                          ]),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(l10n.upgradeNow),
                          ),
                          onPressed: () {
                            Navigator.of(context).pop();
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const PaywallScreen()))
                                .then((_) => _loadCurrentUser());
                          },
                        ),
                      ],
                    ),
                  );
                }
                return; // Stop the function here
              }
            },
            icon: const Icon(LucideIcons.plus, color: Colors.white),
            label: Text(
              l10n.newTopic,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ),
        ),
        body: RefreshIndicator(
          onRefresh: () async {
            _loadCurrentUser();
            // The StreamBuilder will handle the topics list refresh automatically 
            // if the stream is set up to listen to changes, but re-triggering 
            // the whole widget build is often what users expect.
            setState(() {});
            await Future.delayed(const Duration(seconds: 1));
          },
          child: Scrollbar(
            controller: scrollController, // ✅ attach controller to Scrollbar
            child: StreamBuilder<List<TopicModel>>(
              stream: _learningService.getTopics(uid, currentIsPremium),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(child: Text(l10n.noLearningTopics));
                }
                final topics = snapshot.data!;
                return AnimationLimiter(
                  child: ListView.builder(
                    controller: scrollController, // ✅ same controller here
                    primary: false, // ✅ avoid PrimaryScrollController conflict
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(16.0),
                    itemCount: topics.length,
                    itemBuilder: (context, index) {
                      final topic = topics[index];

                      return AnimationConfiguration.staggeredList(
                        position: index,
                        duration: const Duration(milliseconds: 375),
                        child: SlideAnimation(
                          verticalOffset: 50.0,
                          child: FadeInAnimation(
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 10.0),
                              child: ShadCard(
                                child: Material(
                                  color: Colors.transparent,
                                  child: ListTile(
                                    contentPadding: const EdgeInsets.all(16.0),
                                    leading: CircleAvatar(
                                      backgroundColor:
                                      mapColor(topic.color).withValues(alpha: 0.2),
                                      child: Icon(
                                        SystemTopicLocalizer.getIcon(topic) ?? mapIcon(topic.icon), 
                                        color: mapColor(topic.color)
                                      ),
                                    ),
                                    title: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Flexible(
                                          child: TranslatedText(
                                              SystemTopicLocalizer.getLocalizedTitle(context, topic) ??
                                              TopicLocalizer.localizeTitle(context, topic.titleKey, topic.title),
                                              style: const TextStyle(fontWeight: FontWeight.bold),
                                              overflow: TextOverflow.ellipsis,
                                              skipTranslation: true), // Force skip because we already localized above
                                        ),
                                        if (topic.isPremium) ...[
                                          const SizedBox(width: 6),
                                          ShadBadge(
                                            child: Text(l10n.premium, style: const TextStyle(fontSize: 8)),
                                          ),
                                        ],
                                      ],
                                    ),
                                    subtitle: TranslatedText(
                                      SystemTopicLocalizer.getLocalizedSubtitle(context, topic) ??
                                      TopicLocalizer.localizeSubtitle(context, topic.subtitleKey, topic.subtitle),
                                      skipTranslation: true, // Force skip
                                    ),
                                    trailing: const Icon(Icons.arrow_forward_ios),
                                    onTap: () => _showTopicDialog(context,_currentUser,topic),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ),
      );
  }
}
