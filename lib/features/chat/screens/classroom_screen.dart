import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lingua_leap/app/theme/theme.dart';
import 'package:lingua_leap/features/chat/screens/user_profile_screen.dart';
import 'package:lingua_leap/features/chat/services/chat_service.dart';
import 'package:lingua_leap/models/group_model.dart';
import 'package:lingua_leap/models/lesson_model.dart';
import 'package:lingua_leap/models/message_model.dart';
import 'package:lingua_leap/utils/system_topic_localizer.dart';
import 'package:lingua_leap/utils/topic_localizer.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../../../custom_widgets/loader_until.dart';
import '../../../models/game_model.dart';
import '../../../models/language_strength.dart';
import '../../../models/topic_model.dart';
import '../../../models/user_model.dart';
import '../../../providers/locale_provider.dart';
import '../../../services/language_service.dart';
import '../../../services/notification_service.dart';
import '../../../services/tts_service.dart';
import '../../auth/services/user_service.dart';
import '../../game/services/game_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import '../../game/services/screens/find_game_screen.dart';
import '../../learning/services/learning_service.dart';
import '../../learning/services/screens/lesson_list_screen.dart';
import '../../../l10n/app_localizations.dart';
import '../../monetization/screens/paywall_screen.dart';
import 'game_view.dart';

class ClassroomScreen extends StatefulWidget {
  final GroupModel group;
  const ClassroomScreen({super.key, required this.group});

  @override
  State<ClassroomScreen> createState() => _ClassroomScreenState();
}

class _ClassroomScreenState extends State<ClassroomScreen> {
  final String _currentUserId = FirebaseAuth.instance.currentUser!.uid;
  final GameService _gameService = GameService();
  final ChatService _chatService = ChatService();
  String? _activeGameId; // To track if a game is in progress
  bool _isGlobalGame = false; // To track if the active game is matchmade (global) or group-based
  StreamSubscription? _gameInviteSubscription;
  StreamSubscription? _matchPoolSubscription;
  final Set<String> _notifiedGameIds = {};
  bool _isInviteSheetOpen = false;
  bool _isStartingGame = false;

  @override
  void initState() {
    super.initState();
    NotificationService().subscribeToGroup(widget.group.groupId);
    _chatService.updatePresence(widget.group.groupId, true);
    _registerInGlobalPool();
    _listenForGameInvites();
    _listenForGlobalMatchInvites();
  }

  void _listenForGlobalMatchInvites() {
    // --- Real-time listener for incoming global challenges ---
    _matchPoolSubscription = FirebaseFirestore.instance
        .collection('matchmakingPool')
        .doc(_currentUserId)
        .snapshots()
        .listen((snapshot) {
      if (!snapshot.exists) {
        debugPrint("MATCHMAKING: Pool document for current user not found.");
        return;
      }

      final data = snapshot.data();
      if (data == null) return;

      final status = data['status'];
      debugPrint("MATCHMAKING: Global Invite Listener Status: $status");

      if (status == 'invited') {
        final inviterId = data['inviterId']?.toString();
        final inviterName = data['inviterInfo']?['displayName']?.toString() ?? "Someone";
        final strength = data['languageStrength']?.toString() ?? "Beginner";
        final topic = data['topicTitle']?.toString() ?? "Voice Match";
        final language = data['language']?.toString() ?? widget.group.currentLanguage;

        if (inviterId != null) {
          debugPrint("MATCHMAKING: Showing invitation BottomSheet for $inviterName");
          
          // 🛡️ Important: If we were in a game view (even a cancelled one), exit it now
          if (_activeGameId != null) {
             setState(() => _activeGameId = null);
          }

          _showGlobalInviteSheet(inviterId, inviterName, strength, topic, language);
        }
      } else if (status == 'declined') {
        if (mounted) {
          if (_isInviteSheetOpen) {
            Navigator.of(context, rootNavigator: true).pop();
            _isInviteSheetOpen = false;
          }
          // Reset my status back to waiting so I can be matched again or invite others
          FirebaseFirestore.instance.collection('matchmakingPool').doc(_currentUserId).update({'status': 'waiting'});

          ShadToaster.of(context).show(
            ShadToast(
              description: Text(AppLocalizations.of(context)!.opponentDeclined),
              backgroundColor: Colors.orangeAccent.shade100,
            ),
          );
        }
      } else if (status == 'matched') {
        final gameSessionId = data['gameSessionId']?.toString();
        if (gameSessionId != null && mounted && _activeGameId != gameSessionId) {
          debugPrint("MATCHMAKING: Match identified. Entering Global Game Room: $gameSessionId");
          
          if (_isInviteSheetOpen) {
            Navigator.of(context, rootNavigator: true).pop();
            _isInviteSheetOpen = false;
          }

          setState(() {
            _activeGameId = gameSessionId;
            _isGlobalGame = true;
          });
        }
      } else if (status == 'waiting') {
        // User is just in the pool, no need to pop anything here.
        // Popping here would close the ClassroomScreen itself!
      }
    }, onError: (error) {
      debugPrint("MATCHMAKING ERROR: Listener Error: $error");
    });
  }

  void _registerInGlobalPool() async {
    // Register user in pool based on strength and language match only
    try {
      final user = await UserService().getUserProfile(_currentUserId);
      final strength = user?.languageStrength?.name;
      final language = widget.group.currentLanguage;

      if (strength != null) {
        // 🛡️ Safety: Check if we already have an active status (invited/matched) 
        // immediately before registering, to avoid overwriting a pending invite.
        final poolDoc = await FirebaseFirestore.instance.collection('matchmakingPool').doc(_currentUserId).get();
        if (poolDoc.exists) {
          final currentStatus = poolDoc.data()?['status'];
          if (currentStatus == 'invited' || currentStatus == 'matched') {
            debugPrint("MATCHMAKING: Skipping auto-registration. User is currently $currentStatus.");
            return;
          }
        }

        // We register with language and strength. Topic is provided by the challenger.
        await _gameService.registerInPool(
          _currentUserId,
          strength,
          language,
          widget.group.groupId,
        );
      }
    } catch (e) {
      debugPrint("Pool Registration Error: $e");
    }
  }

  void _showGlobalInviteSheet(String inviterId, String inviterName, String strength, String topic, String language) {
    // --- Modern BottomSheet for Accepting/Declining Global Matches ---
    if (!mounted) return;

    bool isAccepting = false;

    final l10n = AppLocalizations.of(context)!;

    showShadSheet(
      context: context,
      side: ShadSheetSide.bottom,
      builder: (sheetContext) {
        _isInviteSheetOpen = true;
        return StatefulBuilder(
          builder: (context1, setSheetState) {
            return ShadSheet(
              title: Text(l10n.globalMatchInvite),
              description: Text(l10n.globalMatchChallengeDetails(inviterName, strength, topic, language)),
              actions: [
                ShadButton.outline(
                  enabled: !isAccepting,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(l10n.maybeLater),
                  ),
                  onPressed: () {
                    _gameService.respondToMatchInvite(inviterId, false);
                    Navigator.pop(sheetContext);
                    _isInviteSheetOpen = false;
                  },
                ),
                ShadButton(
                  enabled: !isAccepting,
                  onPressed: () async {
                    setSheetState(() => isAccepting = true);
                    try {
                      // Safety: Check if document still indicates 'invited' before calling function
                      final snap = await FirebaseFirestore.instance.collection('matchmakingPool').doc(_currentUserId).get();
                      final currentStatus = snap.data()?['status'];
                      
                      if (snap.exists && currentStatus == 'invited') {
                        await _gameService.respondToMatchInvite(inviterId, true);
                      } else {
                        debugPrint("MATCHMAKING: Skipping response call. Status is $currentStatus (expected 'invited').");
                        if (mounted) {
                           ShadToaster.of(context).show(
                             ShadToast(
                               description: Text(l10n.opponentDeclined), // Reusing similar message
                               backgroundColor: Colors.orangeAccent.shade100,
                             ),
                           );
                        }
                      }
                    } finally {
                      if (mounted) {
                        setSheetState(() => isAccepting = false);
                      }
                    }
                    if (context.mounted) {
                      _isInviteSheetOpen = false;
                    }
                  },
                  child: isAccepting 
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(l10n.acceptChallenge),
                      ),
                ),
              ],
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Row(
                  children: [
                    Container(
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                        color: Colors.orange.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.orange.withValues(alpha: 0.3), width: 2),
                      ),
                      child: const Icon(Icons.public, color: Colors.orange, size: 28),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            l10n.globalMatchAwaiting,
                            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17, letterSpacing: -0.5),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            l10n.globalMatchAwaitingSubtitle(language),
                            style: const TextStyle(fontSize: 13, color: Colors.grey, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
        );
      }
    ).then((_) => _isInviteSheetOpen = false);
  }

  void _listenForGameInvites() {
    _gameInviteSubscription = _gameService
        .getGroupGamesStream(widget.group.groupId)
        .listen((games) {
      debugPrint("Invite Stream: Received ${games.length} games");
      if (games.isEmpty) return;

      // Filter games that the user is part of and hasn't been notified about yet
      for (final game in games) {
        final bool isParticipant = game.players.contains(_currentUserId);
        final bool alreadyNotified = _notifiedGameIds.contains(game.gameId);
        final bool notInGame = _activeGameId == null;
        
        // Window of 60 minutes to consider a game "active and new"
        final gameTime = game.createdAt.toDate();
        final now = DateTime.now();
        final diff = now.difference(gameTime).inMinutes.abs();
        
        debugPrint("MATCH CHECK [${game.gameId}]: Status: ${game.status}, Participant: $isParticipant, Notified: $alreadyNotified, Fresh: ${diff < 60}");

        if (game.status == GameStatus.inProgress && mounted && _activeGameId != game.gameId && isParticipant && diff < 5) {
           debugPrint("MATCH CONFIRMED: Status changed to inProgress recently. Transitioning.");
           if (_isInviteSheetOpen) {
              Navigator.of(context, rootNavigator: true).pop();
              _isInviteSheetOpen = false;
           }
           setState(() {
             _activeGameId = game.gameId;
             _isGlobalGame = false;
           });
           break;
        }

        if (isParticipant && !alreadyNotified && notInGame && diff < 60 && !_isStartingGame && game.status == GameStatus.waiting) {
          debugPrint("INVITE TRIGGERED: Showing invitation UI for ${game.gameId}");
          _notifiedGameIds.add(game.gameId);
          _showGameInvitation(game);
          break; // Show one invitation at a time
        }
      }
    }, onError: (error) {
      debugPrint("Error listening for game invites: $error");
    });
  }

  void _showGameInvitation(GameModel game) {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;

    showShadSheet(
      context: context,
      side: ShadSheetSide.bottom,
      builder: (sheetContext) {
        _isInviteSheetOpen = true;
        return ShadSheet(
          title: Text(l10n.voiceGameReady),
          description: Text(l10n.voiceGameReadySubtitle),
          actions: [
            ShadButton.outline(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(l10n.maybeLater),
              ),
              onPressed: () {
                _gameService.leaveGame(widget.group.groupId, game.gameId, _currentUserId);
                Navigator.of(sheetContext).pop();
                _isInviteSheetOpen = false;
              },
            ),
            ShadButton(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(l10n.joinMatch),
              ),
              onPressed: () async {
                await _gameService.joinGroupGame(widget.group.groupId, game.gameId);
                if (context.mounted) {
                  _isInviteSheetOpen = false;
                }
                // Transition will be handled by the listener automatically
              },
            ),
          ],
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Row(
              children: [
                Container(
                  height: 48,
                  width: 48,
                  decoration: BoxDecoration(
                    color: AppTheme.accentColor.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                    border: Border.all(color: AppTheme.accentColor.withValues(alpha: 0.3), width: 2),
                  ),
                  child: const Icon(Icons.videogame_asset_rounded, color: AppTheme.accentColor, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.friendlyMatchAwaiting,
                        style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17, letterSpacing: -0.5),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.friendlyMatchAwaitingSubtitle,
                        style: const TextStyle(fontSize: 13, color: Colors.grey, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ).then((_) => _isInviteSheetOpen = false);
  }

  void _startGame(String? strength, String? topicId,String lessonId, {List<String>? players}) async {

    setState(() => _isStartingGame = true);
    final gameId = await showLoaderUntil(
      context,
      _gameService.startGame(widget.group, strength, topicId, lessonId, selectedPlayers: players),
      message: AppLocalizations.of(context)!.startingGame,
    );
    if (mounted) setState(() => _isStartingGame = false);

    if(gameId == null) return;

    if(gameId["success"] == false){
      if(!mounted) return;
      ShadToaster.of(context).show(
        ShadToast(
          title: Text(AppLocalizations.of(context)!.errorTitle),
          description: Text(gameId['message']),
            backgroundColor: Colors.redAccent.shade100,
        ),
      );
      return;
    }
    if (mounted) {
      setState(() {
        _activeGameId = gameId['gameId'];
        _isGlobalGame = false;
      });
    }
  }

  // ** 2. ADD THE DIALOG LOGIC HERE **
  void _showGameModeDialog() {
    String? topicId;
    String? selectedLessonId;
    String? userSelectedStrength;

    // These will hold the state of the dropdowns
    TopicModel? selectedTopic;
    LessonModel? selectedLesson;
    LanguageStrength? selectedStrength;

    // Player selection state
    Set<String> selectedPlayerIds = {_currentUserId}; // Current user is always selected
    List<UserModel> members = [];

    // Data for the dropdowns
    List<TopicModel?> topics = [];
    List<LessonModel> lessons = [];

    // Loading states
    bool isTopicsLoading = true;
    bool isLessonsLoading = false;
    bool isMembersLoading = true;
    bool isPremium = false;

    final LearningService learningService = LearningService();
    final UserService userService = UserService();
    final l10n = AppLocalizations.of(context)!;

    final ShadSelectController<LanguageStrength> strengthController = ShadSelectController<LanguageStrength>();

    showDialog(
      context: context,
      builder: (context1) => StatefulBuilder(
        builder: (context1, setState) {
          // Function to call when topic changes
          void onTopicChanged(TopicModel? topic) async {

            if (topic == null) return;

            setState(() {
              selectedTopic = topic;
              topicId = topic.id;
              isLessonsLoading = true;
              lessons = [];
              selectedLesson = null;
            });

            lessons = await learningService.getGameLessonsForTopic(topicId!, widget.group.currentLanguage);

            setState(() {
              isLessonsLoading = false;
              selectedLesson = lessons.isNotEmpty ? lessons.first : null;
              selectedLessonId = lessons.isNotEmpty ? lessons.first.id : null;
            });
          }

          // Function to fetch initial topics
          void fetchTopics() async {
            final user = await userService.getUserProfile(_currentUserId);
            final bool premiumStatus = user?.subscriptionStatus == 'premium';
            topics = await learningService.getTopicsOnce(uid: _currentUserId, isPremium: premiumStatus);
            if (topics.isEmpty) {
              if(!mounted) return;
              ShadToaster.of(context).show(
                ShadToast(
                  description: Text(l10n.noTopicsFound,
                    style: TextStyle(color: Colors.redAccent.shade100),)
                ));
              return;
            }
            setState(() {
              isPremium = premiumStatus;
              isTopicsLoading = false;
              if (selectedTopic != null) {
                onTopicChanged(selectedTopic); // Auto-load lessons
              }
            });
          }

          // Function to fetch group members
          void fetchMembers() async {
            final profiles = await Future.wait(
              widget.group.members.map((uid) => userService.getUserProfile(uid))
            );
            if (mounted) {
              setState(() {
                members = profiles.whereType<UserModel>().toList();
                isMembersLoading = false;
              });
            }
          }

          // Fetch initial data
          if (isTopicsLoading) fetchTopics();
          if (isMembersLoading) fetchMembers();

          final double screenWidth = MediaQuery.sizeOf(context).width;
          final double screenHeight = MediaQuery.sizeOf(context).height;
          final double dialogWidth = screenWidth > 600 ? 540.0 : screenWidth * 0.92;
          final double dialogMaxHeight = screenHeight * 0.85;

          return ShadDialog(
            expandActionsWhenTiny: false,
            removeBorderRadiusWhenTiny: false,
            constraints: BoxConstraints(
              maxWidth: dialogWidth,
              maxHeight: dialogMaxHeight,
            ),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(l10n.selectLanguageLevel),
                ),
                ShadIconButton.ghost(
                  padding: EdgeInsets.zero,
                  icon: const Icon(Icons.help_outline_rounded, size: 20, color: AppTheme.accentColor),
                  onPressed: _showGameRulesDialog,
                ),
              ],
            ),
            description: Text(l10n.startGameDialogDescription),
            child: SizedBox(
              width: dialogWidth,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 10),
                    // --- Topic & Lesson Selection ---
                    Row(
                      children: [
                        Expanded(
                          child: isTopicsLoading
                            ? const Center(child: CircularProgressIndicator(strokeWidth: 2))
                            : ShadSelect<TopicModel>(
                                initialValue: selectedTopic,
                                placeholder: Text(l10n.topicLabel),
                                onChanged: onTopicChanged,
                                options: topics.map((topic) {
                                  final localizedTitle = SystemTopicLocalizer.getLocalizedTitle(context, topic!) ??
                                      TopicLocalizer.localizeTitle(context, topic.titleKey, topic.title);
                                  return ShadOption<TopicModel>(
                                    value: topic,
                                    child: Text(localizedTitle, overflow: TextOverflow.ellipsis, maxLines: 1),
                                  );
                                }).toList(),
                                selectedOptionBuilder: (context, value) {
                                  final localizedTitle = SystemTopicLocalizer.getLocalizedTitle(context, value) ??
                                      TopicLocalizer.localizeTitle(context, value.titleKey, value.title);
                                  return ShadOption(value: value, child: Text(localizedTitle, overflow: TextOverflow.ellipsis, maxLines: 1));
                                },
                              ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: isLessonsLoading
                            ? const Center(child: CircularProgressIndicator(strokeWidth: 2))
                            : ShadSelect<LessonModel>(
                                initialValue: selectedLesson,
                                placeholder: Text(l10n.lessonLabel),
                                onChanged: (value){
                                  setState(() {
                                    selectedLesson = value!;
                                    selectedLessonId = value.id;
                                  });
                                },
                                options: lessons.map((lesson) => ShadOption<LessonModel>(
                                  value: lesson,
                                  child: Text(lesson.title, overflow: TextOverflow.ellipsis, maxLines: 1),
                                )).toList(),
                                selectedOptionBuilder: (context, value) => ShadOption(value: value, child: Text(value.title, overflow: TextOverflow.ellipsis, maxLines: 1)),
                              ),
                        ),
                      ],
                    ),
                    if (selectedTopic != null && !isLessonsLoading && lessons.isEmpty) ...[
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.amber.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.amber.withValues(alpha: 0.3)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(LucideIcons.alertTriangle, color: Colors.amber, size: 18),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    "No lessons found in ${widget.group.currentLanguage}",
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.amber),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "This topic has no active lessons in ${widget.group.currentLanguage}. Please visit Class / Learning Track to complete or generate lessons before playing a Voice Game.",
                              style: TextStyle(fontSize: 11, color: Colors.grey.shade700, height: 1.3),
                            ),
                            const SizedBox(height: 8),
                            Align(
                              alignment: Alignment.centerRight,
                              child: ShadButton.ghost(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                onPressed: () {
                                  Navigator.pop(context1);
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => LessonListScreen(topic: selectedTopic!),
                                    ),
                                  );
                                },
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(LucideIcons.bookOpen, size: 14, color: AppTheme.accentColor),
                                    SizedBox(width: 4),
                                    Text("Go to Class / Lessons", style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppTheme.accentColor)),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    // --- Strength Dropdown ---
                    ShadSelect<LanguageStrength>(
                      controller: strengthController,
                      initialValue: selectedStrength,
                      placeholder: Text(l10n.selectDifficulty),
                      onChanged: (value){
                        if (!isPremium && value != LanguageStrength.beginner) {
                          strengthController.value = selectedStrength == null ? {} : {selectedStrength!}; 
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const PaywallScreen()));
                          return;
                        }
                        setState(() {
                          selectedStrength = value!;
                          userSelectedStrength = selectedStrength!.name;
                        });
                      },
                      options: LanguageStrength.values.map((strength) {
                        final bool isDisabled = !isPremium && strength != LanguageStrength.beginner;
                        return ShadOption<LanguageStrength>(
                          value: strength,
                          child: Row(
                            children: [
                              Text(
                                strength.name[0].toUpperCase() + strength.name.substring(1),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: TextStyle(
                                  color: isDisabled ? Colors.grey : null,
                                ),
                              ),
                              if (isDisabled) ...[
                                const Spacer(),
                                const Icon(LucideIcons.lock, size: 14, color: Colors.grey),
                              ]
                            ],
                          ),
                        );
                      }).toList(),
                      selectedOptionBuilder: (context, value) => ShadOption(
                        value: value,
                        child: Text(
                          value.name.toUpperCase(),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // --- Player Selection ---
                    Text(l10n.selectFriendlyPlayers, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    const SizedBox(height: 8),
                    StreamBuilder<List<String>>(
                      stream: _chatService.getPresenceStream(widget.group.groupId),
                      builder: (context, presenceSnapshot) {
                        final liveIds = presenceSnapshot.data ?? [];
                        return Material(
                          color: Colors.transparent,
                          child: Container(
                            height: 180,
                            decoration: BoxDecoration(
                              border: Border.all(color: ShadTheme.of(context).colorScheme.border),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: ListView.builder(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              itemCount: members.length,
                              itemBuilder: (context, index) {
                                final member = members[index];
                                final isMe = member.uid == _currentUserId;
                                final isLive = liveIds.contains(member.uid);
                                final isSelected = selectedPlayerIds.contains(member.uid);
    
                                return Material(
                                  color: Colors.transparent,
                                  child: ListTile(
                                    dense: true,
                                    onTap: isMe ? null : () {
                                      setState(() {
                                        if (isSelected) {
                                          selectedPlayerIds.remove(member.uid);
                                        } else {
                                          selectedPlayerIds.add(member.uid);
                                        }
                                      });
                                    },
                                    leading: Stack(
                                      children: [
                                        ShadAvatar(member.profilePictureUrl, size: const Size(32, 32)),
                                        if (isLive)
                                          Positioned(
                                            right: 0,
                                            bottom: 0,
                                            child: Container(
                                              width: 10,
                                              height: 10,
                                              decoration: BoxDecoration(
                                                color: Colors.green,
                                                shape: BoxShape.circle,
                                                border: Border.all(color: Colors.white, width: 2),
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                    title: Text(
                                      member.displayName + (isMe ? " (You)" : ""),
                                      style: TextStyle(fontSize: 13, fontWeight: isMe ? FontWeight.bold : FontWeight.normal),
                                    ),
                                    subtitle: Text(isLive ? l10n.liveInChat : l10n.away, 
                                      style: TextStyle(fontSize: 11, color: isLive ? Colors.green : Colors.grey)),
                                    trailing: isMe 
                                      ? const Icon(Icons.check_circle, color: Colors.blue, size: 20)
                                      : Icon(
                                          isSelected ? Icons.check_box : Icons.check_box_outline_blank,
                                          color: isSelected ? ShadTheme.of(context).colorScheme.primary : Colors.grey,
                                        ),
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      }
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: ShadButton.ghost(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(l10n.findMatch, style: const TextStyle(fontWeight: FontWeight.bold)),
                            ),
                            onPressed: () {
                              if(topicId == null || userSelectedStrength == null){
                                _showError(context, l10n.errorSelectTopicStrength);
                                return;
                              }
                              if (lessons.isEmpty || selectedLessonId == null) {
                                _showError(context, "No lessons available for this topic in ${widget.group.currentLanguage}. Please practice or generate lessons in Class first!");
                                return;
                              }
                              Navigator.pop(context);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => FindGameScreen(
                                    group: widget.group,
                                    strength: selectedStrength!.name,
                                    topic: selectedTopic!.title,
                                    topicId: topicId,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ShadButton(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(l10n.friendly, style: const TextStyle(fontWeight: FontWeight.bold)),
                            ),
                            onPressed: () {
                              if(topicId == null || selectedLessonId == null || userSelectedStrength == null || lessons.isEmpty){
                                _showError(context, "No lessons available for this topic in ${widget.group.currentLanguage}. Please practice or generate lessons in Class first!");
                                return;
                              }
                              if (selectedPlayerIds.length < 2) {
                                _showError(context, l10n.errorSelectAtLeastTwoPlayers);
                                return;
                              }
                              Navigator.pop(context);
                              _startGame(userSelectedStrength, topicId, selectedLessonId!, players: selectedPlayerIds.toList());
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        }
      ),
    );
  }

  void _showError(BuildContext context, String message) {
    final l10n = AppLocalizations.of(context)!;
    ShadToaster.of(context).show(
      ShadToast(
        title: Center(child: Text(l10n.errorTitle.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold))),
        description: Center(child: Text(message)),
        backgroundColor: Colors.redAccent.shade100,
      )
    );
  }

  void _showGameRulesDialog() {
    final l10n = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final double dialogWidth = screenWidth > 600 ? 540.0 : screenWidth * 0.92;
    showShadDialog(
      context: context,
      builder: (context) => ShadDialog(
        removeBorderRadiusWhenTiny: false,
        constraints: BoxConstraints(
          maxWidth: dialogWidth,
          maxHeight: MediaQuery.sizeOf(context).height * 0.8,
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.accentColor.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(LucideIcons.gamepad2, color: AppTheme.accentColor, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.voiceGameRulesTitle,
                    style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
                  ),
                  Text(
                    l10n.voiceGameRulesDescription,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600, fontWeight: FontWeight.normal),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          ShadButton(
            width: double.infinity,
            size: ShadButtonSize.lg,
            onPressed: () => Navigator.of(context).pop(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(LucideIcons.check, size: 18),
                const SizedBox(width: 8),
                Text(l10n.gotIt, style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            children: [
              _buildSleekRuleCard(
                icon: LucideIcons.mic,
                iconColor: Colors.deepOrange,
                badge: l10n.turnsRuleTitle.toUpperCase(),
                title: l10n.turnsRuleTitle,
                description: l10n.turnsRuleDescription,
              ),
              _buildSleekRuleCard(
                icon: LucideIcons.trophy,
                iconColor: Colors.amber.shade700,
                badge: l10n.scoringRuleTitle.toUpperCase(),
                title: l10n.scoringRuleTitle,
                description: l10n.scoringRuleDescription,
              ),
              _buildSleekRuleCard(
                icon: LucideIcons.globe,
                iconColor: Colors.blue,
                badge: l10n.findMatchRuleTitle.toUpperCase(),
                title: l10n.findMatchRuleTitle,
                description: l10n.findMatchRuleDescription,
              ),
              _buildSleekRuleCard(
                icon: LucideIcons.users,
                iconColor: Colors.indigo,
                badge: l10n.friendlyRuleTitle.toUpperCase(),
                title: l10n.friendlyRuleTitle,
                description: l10n.friendlyRuleDescription,
              ),
              _buildSleekRuleCard(
                icon: LucideIcons.sparkles,
                iconColor: Colors.purple,
                badge: l10n.difficultyRuleTitle.toUpperCase(),
                title: l10n.difficultyRuleTitle,
                description: l10n.difficultyRuleDescription,
              ),
              _buildSleekRuleCard(
                icon: LucideIcons.bookOpen,
                iconColor: Colors.teal,
                badge: l10n.prerequisiteRuleTitle.toUpperCase(),
                title: l10n.prerequisiteRuleTitle,
                description: l10n.prerequisiteRuleDescription,
              ),
              _buildSleekRuleCard(
                icon: LucideIcons.shieldCheck,
                iconColor: Colors.green,
                badge: l10n.fairplayRuleTitle.toUpperCase(),
                title: l10n.fairplayRuleTitle,
                description: l10n.fairplayRuleDescription,
              ),
              _buildSleekRuleCard(
                icon: LucideIcons.xCircle,
                iconColor: Colors.redAccent,
                badge: l10n.cancellationRuleTitle.toUpperCase(),
                title: l10n.cancellationRuleTitle,
                description: l10n.cancellationRuleDescription,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSleekRuleCard({
    required IconData icon,
    required Color iconColor,
    required String badge,
    required String title,
    required String description,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: ShadTheme.of(context).colorScheme.muted.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: ShadTheme.of(context).colorScheme.border.withValues(alpha: 0.6),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: iconColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        badge,
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                          color: iconColor,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600, height: 1.35),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


  @override
  void dispose() {
    _chatService.updatePresence(widget.group.groupId, false);
    _gameInviteSubscription?.cancel();
    _matchPoolSubscription?.cancel();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Column(
          children: [
            Text(widget.group.groupName),
            if (widget.group.groupMotto != null && widget.group.groupMotto!.isNotEmpty)
              Text(
                widget.group.groupMotto!,
                style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w300, color: Colors.grey),
              ),
          ],
        ),
        centerTitle: true,
        actions: [
          if (_activeGameId == null)
            ShadButton.ghost(
              onPressed: _showGameModeDialog,
              leading: const Icon(Icons.videogame_asset_outlined,color:AppTheme.accentColor),
              child: Text(l10n.joinMatch), // Replaced fragile logic with joinMatch or similar
            )
          else
            ShadButton.ghost(
              onPressed: () => setState(() => _activeGameId = null),
              leading: const Icon(Icons.chat_bubble_outline,color: AppTheme.accentColor,),
              child: Text(l10n.chatTitle),
            ),
        ],
      ),
      body:_activeGameId == null
          ? ChatView(currentUserId: _currentUserId, group: widget.group,)
          : GameView(
              gameId: _activeGameId!, 
              groupId: _isGlobalGame ? null : widget.group.groupId, 
              group: widget.group,
              onExit: (triggerNewMatch) {
                setState(() => _activeGameId = null);
                if (triggerNewMatch) {
                  _showGameModeDialog();
                }
              },
            ),
    );
  }
}

class ChatView extends StatefulWidget {
  final String currentUserId;
  final GroupModel group;

  const ChatView({
    super.key,
    required this.currentUserId,
    required this.group,
  });

  @override
  State<ChatView> createState() => _ChatViewState();
}
class DateHeader {
  final DateTime date;
  DateHeader(this.date);
}

class _ChatViewState extends State<ChatView> {
  final ChatService _chatService = ChatService();
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  MessageModel? _editingMessage;
  final TextEditingController _editMessageController = TextEditingController();
  MessageModel? _replyingToMessage;
  final _languageService = LanguageService();
  late final TextToSpeechService _ttsService = TextToSpeechService(languageService: _languageService );
  String? groupLanguageCode;
  bool _isLoadingLanguage = true; // Start in a loading state
  Timer? _typingTimer;
  bool _isCurrentlyTyping = false;
  String? _currentUserName;
  Map<String, String?> _memberAvatars = {};
  List<UserModel> _groupMembers = [];
  bool _showMentionsList = false;

  late Stream<List<String>> _presenceStream;
  late Stream<List<MessageModel>> _messagesStream;
  late Stream<List<String>> _typingStream;

  @override
  void initState() {
    super.initState();
    _presenceStream = _chatService.getPresenceStream(widget.group.groupId);
    _messagesStream = _chatService.getMessagesStream(widget.group.groupId);
    _typingStream = _chatService.getTypingUsersStream(widget.group.groupId);

    getGroupLangCode();
    _loadGroupMembers();
    _loadCurrentUserName();
    _messageController.addListener(_onTextChanged);
  }

  Future<void> _loadGroupMembers() async {
    final List<UserModel?> profiles = await Future.wait(
      widget.group.members.map((uid) => UserService().getUserProfile(uid))
    );
    if (mounted) {
      setState(() {
        _groupMembers = profiles.whereType<UserModel>().toList();
        _memberAvatars = {
          for (var m in _groupMembers) m.uid: m.profilePictureUrl
        };
      });
    }
  }

  Future<void> _loadCurrentUserName() async {
    final user = await UserService().getUserProfile(widget.currentUserId);
    if (mounted) {
      setState(() {
        _currentUserName = user?.displayName ?? "User";
      });
    }
  }

  void _onTextChanged() {
    final text = _messageController.text;
    final selection = _messageController.selection;
    
    bool shouldShowMentions = false;
    if (text.isNotEmpty && selection.isValid) {
      final cursorPosition = selection.baseOffset;
      final textBeforeCursor = text.substring(0, cursorPosition);
      
      final lastAtSign = textBeforeCursor.lastIndexOf('@');
      if (lastAtSign != -1) {
        final textAfterAt = textBeforeCursor.substring(lastAtSign + 1);
        if (lastAtSign == 0 || textBeforeCursor[lastAtSign - 1] == ' ') {
          if (!textAfterAt.contains(' ')) {
            shouldShowMentions = true;
          }
        }
      }
    }

    if (_showMentionsList != shouldShowMentions) {
      setState(() {
        _showMentionsList = shouldShowMentions;
      });
    }

    if (_messageController.text.isEmpty && _isCurrentlyTyping) {
      _stopTyping();
    } else if (_messageController.text.isNotEmpty && !_isCurrentlyTyping) {
      _startTyping();
    }

    if (_isCurrentlyTyping) {
      _typingTimer?.cancel();
      _typingTimer = Timer(const Duration(seconds: 3), () {
        _stopTyping();
      });
    }
  }

  void _startTyping() {
    if (_currentUserName == null) return;
    setState(() => _isCurrentlyTyping = true);
    _chatService.updateTypingStatus(widget.group.groupId, _currentUserName!, true);
  }

  void _stopTyping() {
    if (!_isCurrentlyTyping) return;
    setState(() => _isCurrentlyTyping = false);
    _typingTimer?.cancel();
    _chatService.updateTypingStatus(widget.group.groupId, _currentUserName ?? "", false);
  }

  void _onMentionSelected(UserModel member) {
    final text = _messageController.text;
    final selection = _messageController.selection;
    final cursorPosition = selection.baseOffset;
    final textBeforeCursor = text.substring(0, cursorPosition);
    final textAfterCursor = text.substring(cursorPosition);
    
    final lastAtSign = textBeforeCursor.lastIndexOf('@');
    final newText = '${textBeforeCursor.substring(0, lastAtSign)}@${member.displayName} $textAfterCursor';
                  
    setState(() {
      _messageController.text = newText;
      _messageController.selection = TextSelection.fromPosition(
        TextPosition(offset: lastAtSign + member.displayName.length + 2)
      );
      _showMentionsList = false;
    });
  }

  Future<void> getGroupLangCode() async {
    try {
      // Add a timeout to prevent hanging UI
      String? code = await _languageService
          .getLanguageCode(widget.group.currentLanguage)
          .timeout(const Duration(seconds: 5));
          
      if (!mounted) return;

      setState(() {
        groupLanguageCode = code;
        _isLoadingLanguage = false;
      });
    } catch (e) {
      debugPrint("Error fetching language code: $e");
      if (mounted) {
        setState(() {
          groupLanguageCode = 'en'; // Fallback
          _isLoadingLanguage = false;
        });
      }
    }
  }


  void _startReplyingToMessage(MessageModel message) {
    setState(() {
      _replyingToMessage = message;
    });
    // Focus the main message input TextField
    // _messageFocusNode.requestFocus(); // If you have a FocusNode
  }

  void _cancelReply() {
    setState(() {
      _replyingToMessage = null;
    });
  }

  void _startEditingMessage(MessageModel message) {
    setState(() {
      _editingMessage = message;
      _editMessageController.text = message.text;
    });

    // Show a dialog for editing
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        final l10n = AppLocalizations.of(context)!;
        return AlertDialog(
          title: Text(l10n.editMessageTitle),
          content: TextField(
            controller: _editMessageController,
            autofocus: true,
            maxLines: null, // Allow multiple lines
            decoration: InputDecoration(hintText: l10n.editMessagePlaceholder),
          ),
          actions: <Widget>[
            TextButton(
              child: Text(l10n.cancel),
              onPressed: () {
                Navigator.of(dialogContext).pop();
                setState(() {
                  _editingMessage = null;
                });
              },
            ),
            TextButton(
              child: Text(l10n.save),
              onPressed: () {
                _saveEditedMessage();
                Navigator.of(dialogContext).pop();
              },
            ),
          ],
        );
      },
    ).then((_) {
      if (!mounted) return;
      if (_editingMessage != null && Navigator.of(context).canPop()) {
        setState(() {
          _editingMessage = null;
        });
      }
    });
  }

// Your existing _saveEditedMessage function:
  void _saveEditedMessage() async {
    final l10n = AppLocalizations.of(context)!;
    if (_editingMessage != null && _editMessageController.text.trim().isNotEmpty) { // Added trim()
      final newText = _editMessageController.text.trim();

      try {
        await _chatService.editMessage(
          widget.group.groupId,
          _editingMessage!.id,
          newText,
        );
        // Success: Clear editing state
        setState(() {
          _editingMessage = null;
          // _editMessageController.clear(); // Good practice to clear if controller is reused
        });
        // Optionally show a success confirmation
        // ShadToaster.of(context).show(ShadToast(title: Text("Message updated!")));
      } catch (e) {
        debugPrint("Error saving edited message: $e");
        // Show error to the user
        if (mounted) {
          ShadToaster.of(context).show(
            ShadToast(
              title: Text(l10n.errorTitle),
              description: Text(l10n.couldNotSaveMessage(e.toString())),
              backgroundColor: Colors.redAccent.shade100,
            ),
          );
        }
      }
    } else if (_editingMessage != null && _editMessageController.text.trim().isEmpty) {
      // Handle case where user tries to save an empty message
      if (mounted) {
        ShadToaster.of(context).show(
          ShadToast(
            title: Text(l10n.cannotSave),
            description: Text(l10n.messageEmptyError),
            backgroundColor: Colors.orangeAccent,
          ),
        );
      }
      // Optionally, keep the dialog open and _editingMessage set
      // or reset _editingMessage:
      // setState(() {
      //   _editingMessage = null;
      // });
    } else {
      // _editingMessage is null, nothing to save.
      setState(() {
        _editingMessage = null;
      });
    }
  }

  // Helper function to format date headers
  String _formatDateHeader(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = DateTime(now.year, now.month, now.day - 1);

    if (date == today) {
      return 'Today';
    } else if (date == yesterday) {
      return 'Yesterday';
    } else if (date.year == now.year) {
      return DateFormat('MMMM d').format(date);
    } else {
      return DateFormat('MMMM d, yyyy').format(date);
    }
  }

  // Helper function to process messages and insert date headers
  List<dynamic> _buildDisplayList(List<MessageModel> messages) {
    if (messages.isEmpty) {
      return [];
    }

    List<dynamic> displayList = [];
    DateTime? lastDateHeader;

    for (var message in messages) {
      final messageDate = message.timestamp.toDate();
      final messageDay = DateTime(messageDate.year, messageDate.month, messageDate.day);

      if (lastDateHeader == null || !isSameDay(lastDateHeader, messageDay)) {
        displayList.add(DateHeader(messageDay));
        lastDateHeader = messageDay;
      }
          displayList.add(message);
    }
    return displayList;
  }

  // Helper to check if two DateTime objects represent the same day
  bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }


  @override
  void dispose() {
    _stopTyping(); // Ensure typing status is cleared
    _messageController.dispose();
    _scrollController.dispose();
    _typingTimer?.cancel();
    super.dispose();
  }

  void _sendMessage() async {
    if (_messageController.text.isNotEmpty) {
      String messageText = _messageController.text;
      MessageModel? replyingTo = _replyingToMessage; // Capture before clearing
      
      final nativeLanguageCode = Provider.of<LocaleProvider>(context, listen: false).locale.languageCode;

      await _chatService.sendMessage(
          widget.group.groupId,
          messageText,
          replyingToMessageId: replyingTo?.id,
          replyingToMessageText: replyingTo?.text,
          replyingToSenderName: replyingTo?.senderName,
          senderLanguageCode: nativeLanguageCode,
      );
      _messageController.clear();
      setState(() {
        _replyingToMessage = null; // Clear reply state after sending
      });
      // Scroll to the bottom after sending a message
      _scrollToBottom();
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.minScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (_isLoadingLanguage) {
      return const Center(child: CircularProgressIndicator(strokeWidth: 2,));
    }
    return Container(
      color: ShadTheme.of(context).colorScheme.background,
      child: Column(
        children: [
          // Live Members Bar
          StreamBuilder<List<String>>(
            stream: _presenceStream,
            builder: (context, snapshot) {
              if (!snapshot.hasData || snapshot.data!.isEmpty) return const SizedBox.shrink();
              final liveIds = snapshot.data!;
              final liveMembers = _groupMembers.where((m) => liveIds.contains(m.uid)).toList();
              
              return Container(
                height: 60,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: ShadTheme.of(context).colorScheme.border)),
                ),
                child: Row(
                  children: [
                    Text(l10n.liveNow, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w200)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: liveMembers.length,
                        itemBuilder: (context, index) {
                          final member = liveMembers[index];
                          return Padding(
                            padding: const EdgeInsets.only(right: 8.0,top: 8.0),
                            child: Tooltip(
                             message: member.displayName,
                              child: Stack(
                                children: [
                                  ShadAvatar(member.profilePictureUrl, size: const Size(32, 32)),
                                  Positioned(
                                    right: 0,
                                    bottom: 20,
                                    child: Container(
                                      width: 8,
                                      height: 8,
                                      decoration: const BoxDecoration(
                                        color: Colors.green,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          // Display messages
          Expanded(
            child: StreamBuilder<List<MessageModel>>(
              stream: _messagesStream,
              builder: (context, snapshot) {

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator(strokeWidth: 2,color: AppTheme.accentColor));
                }
                if (snapshot.hasError) {
                  return const Center(child: Text("Error loading messages."));
                }
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text("No messages yet. Say hello!"));
                }

                List<MessageModel> messagesFromStream = snapshot.data!;
                // Process messages to insert date headers
                List<MessageModel> sortedOldestFirst = messagesFromStream.reversed.toList();
                final displayList = _buildDisplayList(sortedOldestFirst);

                // Auto-scroll when new messages arrive
                _scrollToBottom();

                return ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(8.0),
                  reverse: true,
                  itemCount: displayList.length,
                  itemBuilder: (context, index) {

                    // Because ListView is reversed, we access displayList from the end
                    final item = displayList[displayList.length - 1 - index];
                    // final bool isCurrentUser = item.senderId == widget.currentUserId;

                    if (item is DateHeader) {
                      return _buildDateHeaderWidget(item.date);
                    } else if (item is MessageModel) {
                      final message = item;
                      final isCurrentUser = message.senderId == widget.currentUserId;

                      return MessageBubble(
                        key: ValueKey(message.id),
                        message: message,
                        isCurrentUser: isCurrentUser,
                        senderProfileImageUrl: _memberAvatars[message.senderId],
                        onStartReply: (messageToReplyTo) {
                          _startReplyingToMessage(messageToReplyTo);
                        },
                        onStartEdit: (messageToEdit) {
                          if (messageToEdit.senderId == widget.currentUserId) {
                            _startEditingMessage(messageToEdit);
                          }
                        },
                        onDelete: (messageToDelete) {
                          _chatService.deleteMessage(widget.group.groupId, messageToDelete.id);
                        },
                        onCopy: (messageToCopy) {
                          Clipboard.setData(ClipboardData(text: messageToCopy.text));
                          ShadToaster.of(context).show(
                            ShadToast(
                              title: Text(l10n.messageTitle),
                              description: Text(l10n.copiedToClipboard),
                              backgroundColor: Colors.redAccent,
                            ),
                          );
                        },
                        onSpeak: (messageToSpeak) async {
                          await _ttsService.speak(messageToSpeak.text, groupLanguageCode!);
                      },
                        groupLanguageCode: groupLanguageCode!,
                        groupId: widget.group.groupId,
                        groupLanguageName: widget.group.currentLanguage,
                        memberNames: _groupMembers.map((m) => m.displayName).toList(),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                );
              },
            ),
          ),
          // Typing indicator
          StreamBuilder<List<String>>(
            stream: _typingStream,
            builder: (context, snapshot) {
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const SizedBox.shrink();
              }
              final typingUsers = snapshot.data!;
              String text;
              if (typingUsers.length == 1) {
                text = "${typingUsers[0]} is typing...";
              } else if (typingUsers.length == 2) {
                text = "${typingUsers[0]} and ${typingUsers[1]} are typing...";
              } else {
                text = "Several people are typing...";
              }
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                alignment: Alignment.centerLeft,
                child: Text(
                  text,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontStyle: FontStyle.italic,
                    color: Colors.grey.shade600,
                  ),
                ),
              );
            },
          ),
          // Message input field
          MessageInput(
            controller: _messageController,
            onSend: _sendMessage,
            replyingToMessage: _replyingToMessage,
            onCancelReply: _cancelReply,
            showMentionsList: _showMentionsList,
            mentions: _groupMembers,
            onMentionSelected: _onMentionSelected,
          ),
        ],
      ),
    );
  }
  // Widget for displaying the date header
  Widget _buildDateHeaderWidget(DateTime date) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 12.0),
        margin: const EdgeInsets.symmetric(vertical: 10.0),
        decoration: BoxDecoration(
          color: ShadTheme.of(context).colorScheme.background,
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Column(
          children: [
            Text(
              _formatDateHeader(date),
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 2.0),
              child: Text(
                l10n.translationInstruction,
                style: const TextStyle(
                  fontSize: 8.0,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class MessageInput extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  final MessageModel? replyingToMessage; // New
  final VoidCallback? onCancelReply;   // New
  final bool showMentionsList;
  final List<UserModel> mentions;
  final Function(UserModel) onMentionSelected;

  const MessageInput({
    super.key,
    required this.controller,
    required this.onSend,
    this.replyingToMessage,
    this.onCancelReply,
    this.showMentionsList = false,
    this.mentions = const [],
    required this.onMentionSelected,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showMentionsList && mentions.isNotEmpty)
            _buildMentionsList(context),
          if (replyingToMessage != null)
            _buildReplyPreview(context),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: l10n.typeMessagePlaceholder,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  onSubmitted: (_) => onSend(),
                ),
              ),
              const SizedBox(width: 8,height: 20,),
              ShadIconButton(
                onPressed: onSend,
                icon: const Icon(Icons.send, size: 18),
                decoration: ShadDecoration(
                  color: ShadTheme.of(context).colorScheme.primary,
                  shape: BoxShape.circle,
                ),
              )
            ],
          ),
          const SizedBox(height: 45,),
        ],
      ),
    );
  }
  Widget _buildReplyPreview(BuildContext context) {
    // Basic reply preview
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      margin: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        color: ShadTheme.of(context).colorScheme.cardForeground.withValues(alpha: 0.5),
        borderRadius: const BorderRadius.all(Radius.circular(8)),
      ),
      child: Row(
        children: [
          const Icon(Icons.reply, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context)!.replyingTo(replyingToMessage!.senderName),
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                Text(
                  replyingToMessage!.text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ],
            ),
          ),
          ShadIconButton(
            icon: const Icon(Icons.close, size: 16),
            onPressed: onCancelReply,
            padding: EdgeInsets.zero,
          )
        ],
      ),
    );
  }

  Widget _buildMentionsList(BuildContext context) {
    // Filter mentions based on what's after '@'
    final text = controller.text;
    final cursorPosition = controller.selection.baseOffset;
    final textBeforeCursor = text.substring(0, cursorPosition);
    final lastAtSign = textBeforeCursor.lastIndexOf('@');
    final query = textBeforeCursor.substring(lastAtSign + 1).toLowerCase();

    final filteredMentions = mentions.where((m) => 
      m.displayName.toLowerCase().contains(query)
    ).toList();

    if (filteredMentions.isEmpty) return const SizedBox.shrink();

    return Material(
      color: Colors.transparent,
      child: Container(
        constraints: const BoxConstraints(maxHeight: 200),
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: ShadTheme.of(context).colorScheme.popover,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: ShadTheme.of(context).colorScheme.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: ListView.builder(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          itemCount: filteredMentions.length,
          itemBuilder: (context, index) {
            final member = filteredMentions[index];
            return Material(
              color: Colors.transparent,
              child: ListTile(
                dense: true,
                leading: ShadAvatar(
                  member.profilePictureUrl,
                  placeholder: const Icon(Icons.person, size: 20),
                ),
                title: Text(member.displayName, style: const TextStyle(fontSize: 14)),
                onTap: () => onMentionSelected(member),
              ),
            );
          },
        ),
      ),
    );
  }
}
// You can define this enum in the same file as MessageBubble or a common place
enum MessageAction {speak, reply, edit, delete, copy, }

class MessageBubble extends StatefulWidget {
  final MessageModel message;
  final bool isCurrentUser;
  final String? senderProfileImageUrl;
  final Function(MessageModel) onSpeak;
  final Function(MessageModel) onStartReply;
  final Function(MessageModel) onStartEdit;
  final Function(MessageModel) onDelete;
  final Function(MessageModel) onCopy;
  final String groupLanguageCode;
  final String groupLanguageName;
  final String? groupId;
  final List<String> memberNames;


  const MessageBubble({
    super.key,
    required this.message,
    required this.isCurrentUser,
    this.senderProfileImageUrl,
    required this.onSpeak,
    required this.onStartReply,
    required this.onStartEdit,
    required this.onDelete,
    required this.onCopy,
    required this.groupLanguageCode,
    required this.groupLanguageName,
    required this.groupId,
    this.memberNames = const [],
  });

  @override
  State<MessageBubble> createState() => _MessageBubbleState();
}

class _MessageBubbleState extends State<MessageBubble> {
  //State for tap-and-hold translation
  String? _currentlyTranslatingMessageId;
  final ChatService _chatService = ChatService();
  String? _nativeTranslation;
  final _languageService = LanguageService();
  late final TextToSpeechService _ttsService = TextToSpeechService(languageService: _languageService);

  //Determine if the current bubble is the one being translated
  late final bool isBeingTranslated = _currentlyTranslatingMessageId == widget.message.timestamp.toString();

  late String displayText = widget.isCurrentUser
      ? widget.message.originalText
      : widget.message.translatedText ?? widget.message.originalText;

  @override
  void initState() {
    super.initState();
  }

  //Helper function to format the timestamp
  String _formatTimestamp(Timestamp? timestamp, BuildContext context) {
    if (timestamp == null) {
      return 'checking...';
    }
    final DateTime dateTime = timestamp.toDate();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final messageDate = DateTime(dateTime.year, dateTime.month, dateTime.day);

    if (messageDate == today) {
      return DateFormat.jm().format(dateTime);
    } else if (messageDate.year == today.year) {
      return DateFormat('MMM d, hh:mm a').format(dateTime);
    } else {
      return DateFormat('MMM d, yyyy hh:mm a').format(dateTime);
    }
  }

  // --- Context Menu Logic ---
  void _showContextMenu(BuildContext context, Offset longPressPosition) async {
    final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
    final l10n = AppLocalizations.of(context)!;
    final RelativeRect position = RelativeRect.fromRect(
      Rect.fromPoints(
        longPressPosition,
        longPressPosition,
      ),
      Offset.zero & overlay.size,
    );

    final List<PopupMenuEntry<MessageAction>> items = [];

    //Option to add speak
    items.add(
      PopupMenuItem<MessageAction>(
        value: MessageAction.speak,
        child: Material(
          color: Colors.transparent,
          child: ListTile(
            leading: const Icon(Icons.volume_up),
            title: Text(l10n.speak),
          ),
        ),
      ),
    );

    // Option to Reply
    items.add(
      PopupMenuItem<MessageAction>(
        value: MessageAction.reply,
        child: Material(
          color: Colors.transparent,
          child: ListTile(
            leading: const Icon(Icons.reply),
            title: Text(l10n.reply),
          ),
        ),
      ),
    );

    // Option to Edit (only if current user is the sender)
    if (widget.isCurrentUser) {
      items.add(
        PopupMenuItem<MessageAction>(
          value: MessageAction.edit,
          child: Material(
            color: Colors.transparent,
            child: ListTile(
              leading: const Icon(Icons.edit),
              title: Text(l10n.edit),
            ),
          ),
        ),
      );

      //Option to copy
      items.add(
        PopupMenuItem<MessageAction>(
          value: MessageAction.copy,
          child: Material(
            color: Colors.transparent,
            child: ListTile(
              leading: const Icon(Icons.copy),
              title: Text(l10n.copy),
            ),
          ),
        ),
      );

      //Option to Delete
      items.add(
        PopupMenuItem<MessageAction>(
          value: MessageAction.delete,
          child: Material(
            color: Colors.transparent,
            child: ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: Text(l10n.delete, style: const TextStyle(color: Colors.red)),
            ),
          ),
        ),
      );
    }

    final MessageAction? selectedAction = await showMenu<MessageAction>(
      context: context,
      position: position,
      items: items,
      elevation: 8.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)), // Optional styling
    );

    // Handle the selected action
    if (selectedAction != null) {
      switch (selectedAction) {
        case MessageAction.speak:
          widget.onSpeak(widget.message);
          break;
        case MessageAction.reply:
          widget.onStartReply(widget.message);
          break;
        case MessageAction.edit:
          if (widget.isCurrentUser) {
            widget.onStartEdit(widget.message);
          }
          break;
        case MessageAction.delete:
        if (widget.isCurrentUser) {
          widget.onDelete(widget.message);
        }
          break;
        case MessageAction.copy:
          if (widget.isCurrentUser) {
            widget.onCopy(widget.message);
          }
          break;
      }
    }
  }
  // --- End Context Menu Logic ---

  Widget _buildMessageText(String text, double fontSize, Color color) {
    if (widget.memberNames.isEmpty) {
      return Text(text, style: TextStyle(fontSize: fontSize, color: color));
    }

    final List<TextSpan> spans = [];
    
    // Sort names by length descending to match longest names first (prevent partial matches)
    final sortedNames = List<String>.from(widget.memberNames)
      ..sort((a, b) => b.length.compareTo(a.length));
    
    final namesPattern = sortedNames.map((n) => RegExp.escape(n)).join('|');
    final RegExp mentionRegex = RegExp('@($namesPattern)');
    
    text.splitMapJoin(
      mentionRegex,
      onMatch: (Match match) {
        spans.add(TextSpan(
          text: match.group(0),
          style: TextStyle(
            fontWeight: FontWeight.w900, // Extra weighty
            color: widget.isCurrentUser ? Colors.white : ShadTheme.of(context).colorScheme.primary,
          ),
        ));
        return '';
      },
      onNonMatch: (String nonMatch) {
        spans.add(TextSpan(text: nonMatch));
        return '';
      },
    );

    return RichText(
      text: TextSpan(
        style: TextStyle(fontSize: fontSize, color: color),
        children: spans,
      ),
    );
  }

 //make displayText show group language for not currentUser
  @Deprecated("not used")
  Future<String?> displayTextGroupLangNonCurrentUser() async {
    if (!widget.isCurrentUser) {
      final displayGroupLang = await _chatService.translateToNative(widget.message.text, widget.groupLanguageCode);

      setState(() {
        displayText = displayGroupLang;
      });
  }
    return null;
  }

  @override
  Widget build(BuildContext context) {

    final shadColorScheme = ShadTheme.of(context).colorScheme;
    final themeTextScheme = Theme.of(context).textTheme;

    // Determine text color for the message body
    final messageTextColor = widget.isCurrentUser
        ? shadColorScheme.primaryForeground
        : shadColorScheme.foreground;

    // Determine text color for sender name and timestamp (often slightly less prominent)
    final secondaryTextColor = widget.isCurrentUser
        ? shadColorScheme.primaryForeground.withValues(alpha: 0.8)
        : shadColorScheme.mutedForeground;

    final l10n = AppLocalizations.of(context)!;

    final messageContent = ShadGestureDetector(
      onLongPressStart: (LongPressStartDetails details) {
        _showContextMenu(context, details.globalPosition);

      },
      onTap: () async {
          setState(() {
            _currentlyTranslatingMessageId = widget.message.timestamp.toString();
            _nativeTranslation = l10n.translating; // Show loading state
          });
          
          if (!widget.isCurrentUser){
            final nativeLanguageCode = Provider.of<LocaleProvider>(context, listen: false).locale.languageCode;
            
            // Optimization: If original message language matches user's preferred language
            final bool isAlreadyInPreferredLanguage = 
                (widget.message.senderLanguageCode != null && widget.message.senderLanguageCode == nativeLanguageCode) ||
                (widget.message.senderLanguageCode == null && nativeLanguageCode == 'en'); // Fallback for legacy messages

            if (isAlreadyInPreferredLanguage && widget.message.originalText.isNotEmpty) {
              setState(() {
                _nativeTranslation = widget.message.originalText;
              });
              return;
            }

            final translation = await _chatService.translateToNative(widget.message.text, nativeLanguageCode);
            setState(() {
              _nativeTranslation = translation;
            });
            return;
          }
          
          // For current user: Show the translation already stored (the group language version)
          final translation = widget.message.translatedText;
          setState(() {
            _nativeTranslation = translation;
          });

      },
      onDoubleTap: () {
        setState(() {
          _currentlyTranslatingMessageId = null;
          _nativeTranslation = null;
        });
      },

      child: Align(
        alignment: widget.isCurrentUser ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12), // Slightly adjusted padding
          decoration: BoxDecoration(
            color: widget.isCurrentUser
                ? shadColorScheme.primary
                : shadColorScheme.muted,
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(16),
              topRight: const Radius.circular(16),
              bottomLeft: widget.isCurrentUser ? const Radius.circular(16) : const Radius.circular(4), // Differentiated corners
              bottomRight: widget.isCurrentUser ? const Radius.circular(4) : const Radius.circular(16),// Differentiated corners
            ),
          ),
          child: Column(
            // Align content within the bubble based on who the sender is
            crossAxisAlignment: widget.isCurrentUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min, // Important for the Column to wrap content
            children: [
              // Display Sender Name (only if it's not the current user)
              if (!widget.isCurrentUser)
                Padding(
                  padding: const EdgeInsets.only(bottom: 2.0),
                  child: Text(
                    widget.message.senderName.isNotEmpty ? widget.message.senderName : l10n.unknownUser, // Handle empty senderName
                    style: themeTextScheme.labelSmall?.copyWith( // Using labelSmall for a smaller, distinct style
                      fontWeight: FontWeight.bold,
                      color: secondaryTextColor,
                    ),
                  ),
                ),
          
              if (widget.message.replyingToMessageId != null && widget.message.replyingToMessageText != null)
                Container(
                  padding: const EdgeInsets.all(6.0),
                  margin: const EdgeInsets.only(bottom: 4.0),
                  decoration: BoxDecoration(
                    color: (widget.isCurrentUser ? shadColorScheme.accent : shadColorScheme.accentForeground)
                        .withValues(alpha: 0.5), // Slightly different background for quote
                    borderRadius: const BorderRadius.all(Radius.circular(8)),
                    border: Border(
                      left: BorderSide(
                        color: widget.isCurrentUser ? shadColorScheme.primary : shadColorScheme.secondary,
                        width: 3,
                      ),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.message.replyingToSenderName ?? l10n.originalSender,
                        style: themeTextScheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: messageTextColor,
                        ),
                      ),
                      Text(
                        widget.message.replyingToMessageText!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: themeTextScheme.labelSmall?.copyWith(
                          color: messageTextColor,
                        ),
                      ),
                    ],
                  ),
                ),
              // ** The "Bubble on Top" for Translation **
              if (_nativeTranslation != null && !widget.isCurrentUser)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  margin: const EdgeInsets.only(bottom: 4),
                  decoration: BoxDecoration(
                    color: shadColorScheme.popover.withValues(alpha: 0.8),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _nativeTranslation!,
                    style: themeTextScheme.labelMedium?.copyWith(
                      color: shadColorScheme.popoverForeground,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              if (_nativeTranslation != null && widget.isCurrentUser)
                //current user to also translate to group language
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  margin: const EdgeInsets.only(bottom: 4),
                  decoration: BoxDecoration(
                    color: shadColorScheme.popover.withValues(alpha: 0.8),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Flexible(
                        child: Text(
                          _nativeTranslation!,
                          style: themeTextScheme.labelMedium?.copyWith(
                            color: shadColorScheme.popoverForeground,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          _ttsService.speak(_nativeTranslation!, widget.groupLanguageName);
                        },
                        icon: Icon(
                          Icons.volume_up,
                          size: 12,
                          color: widget.isCurrentUser ? shadColorScheme.primary : shadColorScheme.foreground,
                        ),
                      ),
                    ],
                  ),
                ),
              if (!widget.isCurrentUser) 
                Text(
                  widget.message.senderName.isNotEmpty ? widget.message.senderName : l10n.unknownUser,
                  style: themeTextScheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: secondaryTextColor,
                  ),
                ),
              // Use the displayText variable which updates dynamically
              Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Flexible(
                    child: _buildMessageText(
                      displayText, 
                      isBeingTranslated ? 12 : 12.5,
                      widget.isCurrentUser ? shadColorScheme.primaryForeground : shadColorScheme.foreground,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      _ttsService.speak(displayText, widget.groupLanguageName);
                    },
                    icon: Icon(
                      Icons.volume_up,
                      size: 12,
                      color: widget.isCurrentUser ? shadColorScheme.primaryForeground : shadColorScheme.foreground,
                    ),
                  ),
                ],
              ),
              // Spacing
              const SizedBox(height: 4.0),
              // Display Timestamp
              Text(
                _formatTimestamp(widget.message.timestamp, context),
                style: themeTextScheme.labelSmall?.copyWith(
                  color: secondaryTextColor,
                  fontSize: 10,
                ),
              ),
          
            //after displaying message.text and timestamp
              if (widget.message.isEdited == true)
                Padding(
                  padding: const EdgeInsets.only(top: 2.0),
                  child: Text(
                    l10n.edited,
                    style: TextStyle(
                      fontSize: 8.0,
                      fontStyle: FontStyle.italic,
                      color: secondaryTextColor.withValues(alpha: 0.6),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );

    if (widget.isCurrentUser) {
      return messageContent; // Keep current user's messages as they are
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: (){
            //navigate to user profile screen
            Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => UserProfileScreen(userId: widget.message.senderId,),
            )
            );
          },
          child: ShadAvatar(
              widget.senderProfileImageUrl,
            placeholder: const Icon(Icons.person),
            fit: BoxFit.cover,

          ),
        ),
        const SizedBox(width: 8),
        Expanded(child: messageContent),
      ],
    );
  }
}


