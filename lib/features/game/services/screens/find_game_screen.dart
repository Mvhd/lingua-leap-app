import 'dart:async';
import 'dart:math' as math;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lingua_leap/features/auth/services/user_service.dart';
import 'package:lingua_leap/features/chat/screens/game_view.dart';
import 'package:lingua_leap/features/game/services/game_service.dart';
import 'package:lingua_leap/l10n/app_localizations.dart';
import 'package:lingua_leap/models/user_model.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../../../../app/theme/theme.dart';
import '../../../../models/group_model.dart';

class FindGameScreen extends StatefulWidget {
  final String? strength;
  final String? topic;
  final String? topicId;
  final GroupModel? group;
  final String? inviterId; // New: To support direct navigation from notifications

  const FindGameScreen({
    super.key, 
    required this.group, 
    required this.strength, 
    required this.topic, 
    required this.topicId,
    this.inviterId,
  });

  @override
  State<FindGameScreen> createState() => _FindGameScreenState();
}

class _FindGameScreenState extends State<FindGameScreen> with TickerProviderStateMixin {
  final GameService _gameService = GameService();
  final UserService _userService = UserService();
  final String _currentUserId = FirebaseAuth.instance.currentUser!.uid;
  StreamSubscription? _poolSubscription;
  bool _isMatched = false;
  UserModel? _currentUser;
  UserModel? _selectedOpponent;
  bool _isInvitationMode = false;
  bool _isWaitingForAcceptance = false;
  bool _isAccepting = false;

  late AnimationController _animationController;
  late Animation<double> _animation;
  late AnimationController _webRotationController;

  @override
  void initState() {
    super.initState();
    _isInvitationMode = widget.inviterId != null;
    _loadCurrentUser();
    
    if (_isInvitationMode) {
      _loadInviterProfile(widget.inviterId!);
    } else {
      _enterMatchmakingPool();
    }
    
    _listenToMyPoolStatus();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _animation = CurvedAnimation(parent: _animationController, curve: Curves.elasticOut);

    _webRotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    )..repeat();
  }

  Future<void> _loadCurrentUser() async {
    final user = await _userService.getUserProfile(_currentUserId);
    if (mounted) setState(() => _currentUser = user);
  }

  Future<void> _loadInviterProfile(String id) async {
    final inviter = await _userService.getUserProfile(id);
    if (mounted) setState(() => _selectedOpponent = inviter);
  }

  @override
  void dispose() {
    if (!_isMatched && !_isInvitationMode) {
      _gameService.cancelMatchmaking(_currentUserId);
    }
    _poolSubscription?.cancel();
    _animationController.dispose();
    _webRotationController.dispose();
    super.dispose();
  }

  Future<void> _enterMatchmakingPool() async {
    try {
      await _gameService.findGamePartner(
        widget.group!,
        widget.strength!,
        widget.topic!,
        widget.topicId!,
        widget.group!.currentLanguage,
      );
    } catch (e) {
      debugPrint("Matchmaking Pool Error: $e");
    }
  }

  void _listenToMyPoolStatus() {
    _poolSubscription = FirebaseFirestore.instance
        .collection('matchmakingPool')
        .doc(_currentUserId)
        .snapshots()
        .listen((snapshot) async {
      if (!snapshot.exists) return;
      final data = snapshot.data()!;
      final status = data['status'];

      if (mounted) {
        if (status == 'invited' && !_isInvitationMode) {
          // Received an invite while searching -> Switch to invitation UI
          setState(() {
            _isInvitationMode = true;
          });
          _loadInviterProfile(data['inviterId']);
        } else if (status == 'declined') {
          // Invitation was declined by the opponent
          if (mounted) {
            final l10n = AppLocalizations.of(context)!;
            debugPrint("MATCHMAKING: Match declined. Resetting UI for inviter.");
            setState(() {
              _isWaitingForAcceptance = false;
              _selectedOpponent = null;
            });

            ShadToaster.of(context).show(
              ShadToast(
                description: Text(l10n.opponentDeclined),
                backgroundColor: Colors.orangeAccent.shade100,
              ),
            );
            // Reset status back to waiting in pool to continue searching
            FirebaseFirestore.instance.collection('matchmakingPool').doc(_currentUserId).update({'status': 'waiting'});
          }
        } else if (status == 'matched') {
          final gameId = data['gameSessionId'];
          _handleMatchFound(gameId);
        } else if (status == 'waiting' && _isInvitationMode) {
           // Inviter canceled the invite
           setState(() {
             _isInvitationMode = false;
             _selectedOpponent = null;
           });
        }
      }
    });
  }

  Future<void> _handleMatchFound(String gameId) async {
    try {
      final gameSnap = await FirebaseFirestore.instance.collection('games').doc(gameId).get();
      if (gameSnap.exists) {
        final players = gameSnap.data()?['players'] as List?;
        if (players != null) {
          final oppData = players.firstWhere(
            (p) => (p is String ? p : p['uid']) != _currentUserId, 
            orElse: () => null
          );
          if (oppData != null) {
            final uid = oppData is String ? oppData : oppData['uid'];
            
            // 1. Instant update from game document data (Fills info immediately while background fetch runs)
            if (oppData is Map && mounted) {
              setState(() {
                _selectedOpponent = UserModel(
                  uid: uid,
                  displayName: oppData['displayName'] ?? "Opponent",
                  profilePictureUrl: oppData['photoURL'],
                  location: oppData['location'], // ** INCLUDE LOCATION **
                  email: "", 
                  createdAt: Timestamp.now(),
                );
              });
            }

            // 2. Background update with full profile
            final fullProfile = await _userService.getUserProfile(uid);
            if (mounted && fullProfile != null) {
              setState(() => _selectedOpponent = fullProfile);
            }
          }
        }
      }
    } catch (e) {
      debugPrint("Error fetching matched opponent: $e");
    }

    if (mounted) {
      setState(() {
        _isMatched = true;
        _isWaitingForAcceptance = false;
      });
      _animationController.forward();
      Future.delayed(const Duration(seconds: 2), () {
        _navigateToGame(gameId);
      });
    }
  }

  void _navigateToGame(String gameSessionId) {
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => GameView(
            gameId: gameSessionId,
            groupId: null,
            group: widget.group!,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              _isInvitationMode ? Colors.orange.withValues(alpha: 0.1) : AppTheme.accentColor.withValues(alpha: 0.05),
              Colors.indigo.withValues(alpha: 0.1),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildHeader(theme),
                        const SizedBox(height: 16),
                        _buildVSLayout(theme),
                        const SizedBox(height: 16),
                        _buildFooter(theme),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(ShadThemeData theme) {
    final l10n = AppLocalizations.of(context)!;
    String title = l10n.globalMatchmakingTitle;
    if (_isMatched) title = l10n.opponentFound;
    if (_isInvitationMode && !_isMatched) title = l10n.challengeReceived;
    if (_isWaitingForAcceptance && !_isMatched) title = l10n.waitingForResponse;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                title,
                style: theme.textTheme.h3.copyWith(fontWeight: FontWeight.w900),
              ),
            ),
          ),
          ShadIconButton.ghost(
            icon: const Icon(LucideIcons.x),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _buildVSLayout(ShadThemeData theme) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(child: _buildHeroAvatar(_currentUser, l10n.you)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: _buildVSBadge(),
              ),
              if (_isMatched || _isInvitationMode || _isWaitingForAcceptance)
                Flexible(child: _buildHeroAvatar(_selectedOpponent, l10n.opponent, isOpponent: true))
              else
                _buildSearchWebContainer(theme),
            ],
          ),
        ),
        const SizedBox(height: 40),
        if (_isMatched) 
          _buildMatchSuccessUI(theme)
        else if (_isInvitationMode)
          _buildInvitationActions(theme)
        else if (_isWaitingForAcceptance)
          _buildWaitingUI(theme),
      ],
    );
  }

  Widget _buildWaitingUI(ShadThemeData theme) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        const SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(strokeWidth: 2, color: AppTheme.accentColor),
        ),
        const SizedBox(height: 16),
        Text(
          l10n.waitingForOpponentToAccept(_selectedOpponent?.displayName ?? l10n.opponent),
          style: theme.textTheme.muted,
        ),
        const SizedBox(height: 24),
        ShadButton.ghost(
          child: Text(l10n.cancel.toUpperCase()),
          onPressed: () async {
            // 🛡️ Notify opponent that the invite is retracted
            if (_selectedOpponent != null) {
               await _gameService.retractMatchInvite(_selectedOpponent!.uid);
            }
            if (mounted) {
              setState(() {
                _isWaitingForAcceptance = false;
                _selectedOpponent = null;
              });
            }
          },
        ),
      ],
    );
  }

  Widget _buildInvitationActions(ShadThemeData theme) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        Text(
          l10n.opponentWaitingForYou(_selectedOpponent?.displayName ?? l10n.opponent),
          style: theme.textTheme.muted,
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ShadButton.outline(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(l10n.maybeLater.toUpperCase()),
              ),
              onPressed: () async {
                final snap = await FirebaseFirestore.instance.collection('matchmakingPool').doc(_currentUserId).get();
                if (snap.exists && snap.data()?['status'] == 'invited') {
                  _gameService.respondToMatchInvite(_selectedOpponent!.uid, false);
                }
                if (mounted) Navigator.pop(context);
              },
            ),
            const SizedBox(width: 16),
            ShadButton(
              enabled: !_isAccepting,
              onPressed: () async {
                setState(() => _isAccepting = true);
                try {
                  final snap = await FirebaseFirestore.instance.collection('matchmakingPool').doc(_currentUserId).get();
                  final currentStatus = snap.data()?['status'];

                  if (snap.exists && currentStatus == 'invited') {
                    await _gameService.respondToMatchInvite(_selectedOpponent!.uid, true);
                  } else {
                    debugPrint("MATCHMAKING: Skipping response call in FindGameScreen. Status is $currentStatus.");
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
                    setState(() => _isAccepting = false);
                  }
                }
              },
              child: _isAccepting
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(l10n.acceptChallenge.toUpperCase()),
                    ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSearchWebContainer(ShadThemeData theme) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
      width: _isMatched ? 100 : 200,
      height: _isMatched ? 100 : 200,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.3),
        shape: BoxShape.circle,
        border: Border.all(color: AppTheme.accentColor.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: AppTheme.accentColor.withValues(alpha: 0.05),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(100),
        child: _buildMatchWeb(theme),
      ),
    );
  }

  Widget _buildVSBadge() {
    return AnimatedScale(
      duration: const Duration(milliseconds: 600),
      scale: _isMatched ? 0.8 : 1.0,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
            ),
          ],
        ),
        child: const Text(
          "VS",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppTheme.accentColor),
        ),
      ),
    );
  }

  Widget _buildHeroAvatar(UserModel? user, String label, {bool isOpponent = false}) {
    final avatar = Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: _isInvitationMode ? Colors.orange : AppTheme.accentColor, width: 3),
              ),
              child: ShadAvatar(
                user?.profilePictureUrl,
                size: const Size(90, 90),
                placeholder: const Icon(LucideIcons.user, size: 40),
              ),
            ),
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
                ),
                child: Text(
                  _getCountryEmoji(user?.location ?? ''),
                  style: const TextStyle(fontSize: 14),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          user?.displayName ?? label,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
      ],
    );

    if (isOpponent) {
      return ScaleTransition(
        scale: _animation,
        child: FadeTransition(opacity: _animation, child: avatar),
      );
    }
    return avatar;
  }

  Widget _buildMatchWeb(ShadThemeData theme) {
    return StreamBuilder<List<Map<String, dynamic>>>(
      stream: _gameService.getPotentialOpponentsStream(
        widget.group!.groupId,
        widget.group!.currentLanguage,
        widget.strength!,
      ),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          final l10n = AppLocalizations.of(context)!;
          final error = snapshot.error.toString();
          debugPrint("MATCHMAKING ERROR: Stream Error: $error");
          
          if (error.contains("requires an index")) {
             return Center(
               child: Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: Text(l10n.indexRequiredError, 
                   textAlign: TextAlign.center, style: const TextStyle(fontSize: 10, color: Colors.red)),
               ),
             );
          }
          
          return Center(child: Text(l10n.connectionIssueRetrying, style: const TextStyle(fontSize: 10)));
        }
        
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(strokeWidth: 2));
        }

        final opponents = snapshot.data ?? [];

        if (opponents.isEmpty) {
          final l10n = AppLocalizations.of(context)!;
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(LucideIcons.userSearch, color: AppTheme.accentColor.withValues(alpha: 0.5), size: 32),
                const SizedBox(height: 8),
                Text(l10n.lookingForPartners(widget.strength!.toUpperCase(), widget.group!.currentLanguage), 
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500, color: Colors.grey)),
              ],
            ),
          );
        }

        return AnimatedBuilder(
          animation: _webRotationController,
          builder: (context, child) {
            return Stack(
              alignment: Alignment.center,
              children: [
                // Background Radar Painter
                CustomPaint(
                  size: const Size(200, 200),
                  painter: MatchWebPainter(
                    rotation: _webRotationController.value,
                    count: opponents.length,
                  ),
                ),
                // Orbital discovery nodes
                ...List.generate(opponents.length, (index) {
                  final opp = opponents[index];
                  final info = opp['playerInfo'];
                  
                  // Orbital Logic: Split users into 2 rings if many
                  double radius;
                  double speed;
                  int usersInRing;
                  int relativeIndex;

                  if (index < 6) {
                    radius = 45.0;
                    speed = 1.0;
                    usersInRing = math.min(opponents.length, 6);
                    relativeIndex = index;
                  } else {
                    radius = 75.0;
                    speed = -0.5; // Rotate reverse
                    usersInRing = opponents.length - 6;
                    relativeIndex = index - 6;
                  }

                  final angle = (relativeIndex * 2 * math.pi) / usersInRing + 
                                (_webRotationController.value * 2 * math.pi * speed);
                  
                  final x = radius * math.cos(angle);
                  final y = radius * math.sin(angle);

                  return Transform.translate(
                    offset: Offset(x, y),
                    child: GestureDetector(
                      onTap: () => _inviteOpponent(opp),
                      child: Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.center,
                        children: [
                          // Opponent Avatar with Ring
                          Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.accentColor.withValues(alpha: 0.2),
                                  blurRadius: 10,
                                ),
                              ],
                            ),
                            child: ShadAvatar(
                              info['photoURL'],
                              size: const Size(36, 34),
                              placeholder: const Icon(LucideIcons.user, size: 14),
                            ),
                          ),
                          // Detail Badge (Location/Flag)
                          Positioned(
                            top: -10, // Positioned above the avatar
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.1),
                                    blurRadius: 4,
                                  )
                                ],
                              ),
                              child: Text(
                                _getCountryEmoji(info['location'] ?? ''),
                                style: const TextStyle(fontSize: 12),
                              ),
                            ),
                          ),
                          // Short Name Label
                          Positioned(
                            bottom: -14,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.9),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: AppTheme.accentColor.withValues(alpha: 0.1)),
                              ),
                              child: Text(
                                (info['displayName'] as String).split(' ').first,
                                style: const TextStyle(
                                  fontSize: 8,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            );
          },
        );
      },
    );
  }

  String _getCountryEmoji(String location) {
    if (location.isEmpty) return '📍';
    
    // 1. Try to extract and convert 2-letter ISO code (e.g., "NG", "ES", or even "NG-Nigeria")
    final String cleanCode = location.split('-')[0].trim().toUpperCase();
    if (cleanCode.length == 2 && RegExp(r'^[A-Z]{2}$').hasMatch(cleanCode)) {
      try {
        final int first = cleanCode.codeUnitAt(0) - 0x41 + 0x1F1E6;
        final int second = cleanCode.codeUnitAt(1) - 0x41 + 0x1F1E6;
        return String.fromCharCodes([first, second]);
      } catch (e) {
        debugPrint("Flag Conversion Error: $e");
      }
    }

    // 2. Fallback to explicit map for common full names
    final normalized = location.trim().toLowerCase();
    final map = {
      'nigeria': '🇳🇬',
      'united states': '🇺🇸',
      'spain': '🇪🇸',
      'france': '🇫🇷',
      'united kingdom': '🇬🇧',
      'germany': '🇩🇪',
      'italy': '🇮🇹',
      'canada': '🇨🇦',
      'mexico': '🇲🇽',
      'brazil': '🇧🇷',
      'china': '🇨🇳',
      'japan': '🇯🇵',
      'usa': '🇺🇸',
      'uk': '🇬🇧',
    };
    
    return map[normalized] ?? '📍';
  }

  Future<void> _inviteOpponent(Map<String, dynamic> opp) async {
    if (_isWaitingForAcceptance || _isMatched) return;

    final l10n = AppLocalizations.of(context)!;
    final info = opp['playerInfo'];
    setState(() {
      _isWaitingForAcceptance = true;
      _selectedOpponent = UserModel(
        uid: opp['uid'],
        displayName: info['displayName'] ?? l10n.opponent,
        profilePictureUrl: info['photoURL'],
        location: info['location'],
        email: "", 
        createdAt: Timestamp.now(),
      );
    });
    _animationController.forward(from: 0);

    try {
      await _gameService.invitePlayer(
        opp['uid'],
        widget.topicId!,
        widget.strength!,
        widget.group!.groupId,
        widget.group!.currentLanguage,
      );
      if (!mounted) return;
      ShadToaster.of(context).show(
        ShadToast(
          description: Text(l10n.invitationSentTo(_selectedOpponent?.displayName ?? l10n.opponent)),
        ),
      );
    } catch (e) {
      if (mounted) {
        setState(() {
          _isWaitingForAcceptance = false;
          _selectedOpponent = null;
        });
      }
      if (!mounted) return;
      ShadToaster.of(context).show(
        ShadToast(
          description: Text(l10n.failedToSendInvitation),
          backgroundColor: Colors.redAccent.shade100,
        ),
      );
    }
  }

  Widget _buildMatchSuccessUI(ShadThemeData theme) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        const Icon(Icons.check_circle, color: Colors.green, size: 48),
        const SizedBox(height: 12),
        Text(
          l10n.matchAccepted,
          style: theme.textTheme.h4.copyWith(color: Colors.green, fontWeight: FontWeight.bold),
        ),
        Text(l10n.preparingGame, style: theme.textTheme.muted),
      ],
    );
  }

  Widget _buildFooter(ShadThemeData theme) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          if (!_isMatched && !_isInvitationMode)
            Text(
              l10n.tapProfileToInvite,
              style: theme.textTheme.muted.copyWith(fontSize: 13, fontWeight: FontWeight.w500),
            ),
          const SizedBox(height: 16),
          Text(
            l10n.matchmakingTopicFooter(widget.topic!, widget.strength!.toUpperCase()),
            style: theme.textTheme.muted.copyWith(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class MatchWebPainter extends CustomPainter {
  final double rotation;
  final int count;

  MatchWebPainter({required this.rotation, required this.count});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..color = AppTheme.accentColor.withValues(alpha: 0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    // Draw concentric radar rings
    canvas.drawCircle(center, 45, paint);
    canvas.drawCircle(center, 75, paint);
    
    // Draw scanning sweep
    final sweepShader = SweepGradient(
      colors: [
        AppTheme.accentColor.withValues(alpha: 0),
        AppTheme.accentColor.withValues(alpha: 0.2),
      ],
      stops: const [0.7, 1.0],
      transform: GradientRotation(rotation * 2 * math.pi),
    ).createShader(Rect.fromCircle(center: center, radius: 90));

    canvas.drawCircle(center, 90, Paint()..shader = sweepShader);

    // Draw connecting web lines to inner ring
    final innerCount = math.min(count, 6);
    if (innerCount > 0) {
      final linePaint = Paint()
        ..color = AppTheme.accentColor.withValues(alpha: 0.05)
        ..strokeWidth = 0.5;

      for (int i = 0; i < innerCount; i++) {
        final angle = (i * 2 * math.pi) / innerCount + (rotation * 2 * math.pi);
        final endpoint = Offset(
          center.dx + 45 * math.cos(angle),
          center.dy + 45 * math.sin(angle),
        );
        canvas.drawLine(center, endpoint, linePaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant MatchWebPainter oldDelegate) => true;
}
