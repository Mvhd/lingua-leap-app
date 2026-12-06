import 'package:flutter/material.dart';
import 'package:lingua_leap/features/web_landing/widgets/web_store_cta.dart';

class WebActionPointsSection extends StatelessWidget {
  const WebActionPointsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;

    int crossAxisCount = 3;
    if (screenWidth < 750) {
      crossAxisCount = 1;
    } else if (screenWidth < 1100) {
      crossAxisCount = 2;
    }

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth > 900 ? 64 : 24,
        vertical: 60,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Section Header Pill
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF6366F1).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: const Color(0xFF6366F1).withValues(alpha: 0.3),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.bolt_rounded, color: Color(0xFF6366F1), size: 16),
                    SizedBox(width: 6),
                    Text(
                      'ACTION-PACKED ENGINE',
                      style: TextStyle(
                        color: Color(0xFF6366F1),
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Title
              Text(
                'How LinguaLeap Drives True Spoken Fluency',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: screenWidth < 600 ? 30 : 38,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.8,
                  color: isDark ? Colors.white : const Color(0xFF0F172A),
                ),
              ),

              const SizedBox(height: 14),

              // Subtitle
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: Text(
                  'Explore the core action points that make LinguaLeap the most effective and interactive social language learning ecosystem.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.5,
                    color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                  ),
                ),
              ),

              const SizedBox(height: 48),

              // Action Point Cards Layout
              _ActionGrid(
                crossAxisCount: crossAxisCount,
                items: _actionPointData,
              ),

              const SizedBox(height: 60),

              // Mid-body Call To Action Banner
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth < 600 ? 24 : 48,
                  vertical: 40,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4F46E5), Color(0xFF7C3AED), Color(0xFFC026D3)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6366F1).withValues(alpha: 0.35),
                      blurRadius: 28,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.phone_iphone_rounded,
                      color: Colors.white,
                      size: 44,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Ready to Take the Leap?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 600),
                      child: Text(
                        'Download LinguaLeap now on iOS and Android to start your AI-powered voice battles today!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          height: 1.4,
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    const WebStoreCtaButtons(
                      isVerticalOnMobile: false,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionGrid extends StatelessWidget {
  final int crossAxisCount;
  final List<_ActionPointItem> items;

  const _ActionGrid({
    required this.crossAxisCount,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    if (crossAxisCount == 1) {
      return Column(
        children: items.map((item) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: _ActionPointCard(item: item),
          );
        }).toList(),
      );
    }

    final List<Row> rows = [];
    for (int i = 0; i < items.length; i += crossAxisCount) {
      final chunk = items.sublist(
        i,
        i + crossAxisCount > items.length ? items.length : i + crossAxisCount,
      );
      rows.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: chunk.map((item) {
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: _ActionPointCard(item: item),
              ),
            );
          }).toList(),
        ),
      );
    }

    return Column(children: rows);
  }
}

class _ActionPointCard extends StatefulWidget {
  final _ActionPointItem item;

  const _ActionPointCard({required this.item});

  @override
  State<_ActionPointCard> createState() => _ActionPointCardState();
}

class _ActionPointCardState extends State<_ActionPointCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        transform: Matrix4.identity()
          ..translateByDouble(0.0, _isHovered ? -6.0 : 0.0, 0.0, 1.0),
        padding: const EdgeInsets.all(26),
        decoration: BoxDecoration(
          color: isDark
              ? (_isHovered
                  ? const Color(0xFF1E293B)
                  : const Color(0xFF0F172A).withValues(alpha: 0.8))
              : (_isHovered ? Colors.white : Colors.white.withValues(alpha: 0.85)),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _isHovered
                ? widget.item.accentColor
                : (isDark
                    ? Colors.white.withValues(alpha: 0.08)
                    : Colors.black.withValues(alpha: 0.06)),
            width: _isHovered ? 1.8 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: _isHovered
                  ? widget.item.accentColor.withValues(alpha: 0.25)
                  : Colors.black.withValues(alpha: 0.04),
              blurRadius: _isHovered ? 24 : 10,
              offset: Offset(0, _isHovered ? 12 : 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon Badge
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: widget.item.accentColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                widget.item.icon,
                color: widget.item.accentColor,
                size: 28,
              ),
            ),

            const SizedBox(height: 20),

            // Card Title
            Text(
              widget.item.title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: -0.4,
                color: isDark ? Colors.white : const Color(0xFF0F172A),
              ),
            ),

            const SizedBox(height: 8),

            // Card Tagline
            Text(
              widget.item.summary,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: widget.item.accentColor,
              ),
            ),

            const SizedBox(height: 16),

            const Divider(height: 1),

            const SizedBox(height: 16),

            // Bullet points
            ...widget.item.actionPoints.map((point) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check_circle_rounded,
                      color: widget.item.accentColor,
                      size: 16,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        point,
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.4,
                          color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF334155),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _ActionPointItem {
  final IconData icon;
  final String title;
  final String summary;
  final Color accentColor;
  final List<String> actionPoints;

  const _ActionPointItem({
    required this.icon,
    required this.title,
    required this.summary,
    required this.accentColor,
    required this.actionPoints,
  });
}

final List<_ActionPointItem> _actionPointData = const [
  _ActionPointItem(
    icon: Icons.psychology_rounded,
    title: 'Hyper-Personalized AI Lessons',
    summary: 'Adaptive 10-Day Gemini AI Tracks',
    accentColor: Color(0xFF6366F1),
    actionPoints: [
      'Gemini AI analyzes your strengths and weaknesses every 10 days.',
      'Generates fresh, custom lesson paths tailored to your speed.',
      'Focuses on real-world situational dialogue, not boring textbook lines.',
    ],
  ),
  _ActionPointItem(
    icon: Icons.record_voice_over_rounded,
    title: 'Real-Time Voice Validation',
    summary: 'Instant Phonetic & Pitch Evaluation',
    accentColor: Color(0xFF10B981),
    actionPoints: [
      'Speak natively into the app with live acoustic feedback.',
      'AI scores pronunciation, accent alignment, and intonation.',
      'Builds spoken confidence from day one with error correction.',
    ],
  ),
  _ActionPointItem(
    icon: Icons.sports_esports_rounded,
    title: 'Competitive Voice Battles',
    summary: '1v1 & Group Arena Matches',
    accentColor: Color(0xFFEC4899),
    actionPoints: [
      'Challenge friends or up to 5 group members in live voice arenas.',
      'Global matchmaking pairs you with learners at your exact level.',
      'Earn points and climbs leaderboards by speaking accurately under time limits.',
    ],
  ),
  _ActionPointItem(
    icon: Icons.groups_rounded,
    title: 'Social Classrooms & Chat',
    summary: 'Collaborative Language Communities',
    accentColor: Color(0xFF0EA5E9),
    actionPoints: [
      'Join or build active language study groups with live online presence.',
      'Smart @mentions and instant tap-to-translate into your native language.',
      'Combine group points to compete on global team leaderboards.',
    ],
  ),
  _ActionPointItem(
    icon: Icons.translate_rounded,
    title: '29+ Supported Languages',
    summary: 'With Non-Latin Transliterations',
    accentColor: Color(0xFFF59E0B),
    actionPoints: [
      'Learn Spanish, French, German, Japanese, Arabic, Chinese & 23+ more.',
      'Automatic transliterations provided for non-Latin alphabets.',
      'High-fidelity native audio playback for crisp comprehension.',
    ],
  ),
  _ActionPointItem(
    icon: Icons.emoji_events_rounded,
    title: 'Gamified Progress & Streaks',
    summary: 'Addictive Daily Learning Habit',
    accentColor: Color(0xFF8B5CF6),
    actionPoints: [
      'Protect your daily streak momentum with smart streak defense.',
      'Unlock achievement badges, custom avatars, and global rankings.',
      'Daily goals and automated push notifications keep you on track.',
    ],
  ),
];
