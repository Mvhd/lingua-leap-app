import 'package:flutter/material.dart';

class WebAboutSection extends StatelessWidget {
  const WebAboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 850;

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
                    Icon(Icons.info_outline_rounded, color: Color(0xFF6366F1), size: 16),
                    SizedBox(width: 6),
                    Text(
                      'ABOUT LINGUALEAP',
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

              Text(
                'Transforming Solo Study Into a Team Sport',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isMobile ? 28 : 36,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.8,
                  color: isDark ? Colors.white : const Color(0xFF0F172A),
                ),
              ),

              const SizedBox(height: 14),

              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: Text(
                  'LinguaLeap was born out of a desire to eliminate the boredom and isolation of traditional flashcard apps. We harness Google Gemini AI to bring real-world voice coaching and social battle grounds to learners globally.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.6,
                    color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                  ),
                ),
              ),

              const SizedBox(height: 48),

              // 3 About Pillars
              isMobile
                  ? Column(
                      children: const [
                        _AboutPillarCard(
                          icon: Icons.psychology_rounded,
                          title: 'AI-First Pedagogy',
                          description:
                              'Static textbooks cannot adapt to real human speech patterns. LinguaLeap dynamically crafts personalized 10-day lesson tracks tailored to your exact vocabulary speed and pronunciation gaps.',
                          color: Color(0xFF6366F1),
                        ),
                        SizedBox(height: 20),
                        _AboutPillarCard(
                          icon: Icons.record_voice_over_rounded,
                          title: 'Voice-First Confidence',
                          description:
                              'True fluency requires real spoken practice. Our real-time acoustic analysis evaluates your phonetics, accent alignment, and intonation instantly as you speak.',
                          color: Color(0xFF10B981),
                        ),
                        SizedBox(height: 20),
                        _AboutPillarCard(
                          icon: Icons.groups_rounded,
                          title: 'Social Gamification',
                          description:
                              'Learning is exponentially more effective together. Compete in 1v1 voice arenas, build group classrooms, mention teammates, and unlock collective team achievements.',
                          color: Color(0xFFEC4899),
                        ),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Expanded(
                          child: _AboutPillarCard(
                            icon: Icons.psychology_rounded,
                            title: 'AI-First Pedagogy',
                            description:
                                'Static textbooks cannot adapt to real human speech patterns. LinguaLeap dynamically crafts personalized 10-day lesson tracks tailored to your exact vocabulary speed and pronunciation gaps.',
                            color: Color(0xFF6366F1),
                          ),
                        ),
                        SizedBox(width: 20),
                        Expanded(
                          child: _AboutPillarCard(
                            icon: Icons.record_voice_over_rounded,
                            title: 'Voice-First Confidence',
                            description:
                                'True fluency requires real spoken practice. Our real-time acoustic analysis evaluates your phonetics, accent alignment, and intonation instantly as you speak.',
                            color: Color(0xFF10B981),
                          ),
                        ),
                        SizedBox(width: 20),
                        Expanded(
                          child: _AboutPillarCard(
                            icon: Icons.groups_rounded,
                            title: 'Social Gamification',
                            description:
                                'Learning is exponentially more effective together. Compete in 1v1 voice arenas, build group classrooms, mention teammates, and unlock collective team achievements.',
                            color: Color(0xFFEC4899),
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
}

class _AboutPillarCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color color;

  const _AboutPillarCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });

  @override
  State<_AboutPillarCard> createState() => _AboutPillarCardState();
}

class _AboutPillarCardState extends State<_AboutPillarCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: isDark
              ? (_isHovered
                  ? const Color(0xFF1E293B)
                  : const Color(0xFF0F172A).withValues(alpha: 0.8))
              : (_isHovered ? Colors.white : Colors.white.withValues(alpha: 0.85)),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _isHovered
                ? widget.color
                : (isDark
                    ? Colors.white.withValues(alpha: 0.08)
                    : Colors.black.withValues(alpha: 0.06)),
            width: _isHovered ? 1.8 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: _isHovered
                  ? widget.color.withValues(alpha: 0.2)
                  : Colors.black.withValues(alpha: 0.04),
              blurRadius: _isHovered ? 20 : 8,
              offset: Offset(0, _isHovered ? 8 : 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: widget.color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(widget.icon, color: widget.color, size: 28),
            ),
            const SizedBox(height: 20),
            Text(
              widget.title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : const Color(0xFF0F172A),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              widget.description,
              style: TextStyle(
                fontSize: 14,
                height: 1.6,
                color: isDark ? const Color(0xFFCBD5E1) : const Color(0xFF475569),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
