import 'package:flutter/material.dart';

class WebStatsSection extends StatelessWidget {
  const WebStatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth > 900 ? 64 : 24,
        vertical: 40,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: isDark
                  ? const Color(0xFF0F172A).withValues(alpha: 0.9)
                  : Colors.white.withValues(alpha: 0.9),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.08)
                    : Colors.black.withValues(alpha: 0.06),
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF6366F1).withValues(alpha: 0.08),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth < 650) {
                  return Column(
                    children: const [
                      _StatItem(
                        number: '29+',
                        label: 'World Languages',
                        sublabel: 'With full transliteration',
                        icon: Icons.language_rounded,
                        color: Color(0xFF6366F1),
                      ),
                      Divider(height: 32),
                      _StatItem(
                        number: '<50ms',
                        label: 'AI Audio Feedback',
                        sublabel: 'Instant phonetics scoring',
                        icon: Icons.mic_rounded,
                        color: Color(0xFF10B981),
                      ),
                      Divider(height: 32),
                      _StatItem(
                        number: '100%',
                        label: 'Social Voice Arenas',
                        sublabel: '1v1 & Group matchmaking',
                        icon: Icons.sports_esports_rounded,
                        color: Color(0xFFEC4899),
                      ),
                      Divider(height: 32),
                      _StatItem(
                        number: '10 Days',
                        label: 'Dynamic AI Tracks',
                        sublabel: 'Continuously updated lessons',
                        icon: Icons.auto_awesome_rounded,
                        color: Color(0xFF0EA5E9),
                      ),
                    ],
                  );
                }

                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    Expanded(
                      child: _StatItem(
                        number: '29+',
                        label: 'World Languages',
                        sublabel: 'With full transliteration',
                        icon: Icons.language_rounded,
                        color: Color(0xFF6366F1),
                      ),
                    ),
                    _VerticalDivider(),
                    Expanded(
                      child: _StatItem(
                        number: '<50ms',
                        label: 'AI Audio Feedback',
                        sublabel: 'Instant phonetics scoring',
                        icon: Icons.mic_rounded,
                        color: Color(0xFF10B981),
                      ),
                    ),
                    _VerticalDivider(),
                    Expanded(
                      child: _StatItem(
                        number: '100%',
                        label: 'Social Voice Arenas',
                        sublabel: '1v1 & Group matchmaking',
                        icon: Icons.sports_esports_rounded,
                        color: Color(0xFFEC4899),
                      ),
                    ),
                    _VerticalDivider(),
                    Expanded(
                      child: _StatItem(
                        number: '10 Days',
                        label: 'Dynamic AI Tracks',
                        sublabel: 'Continuously updated lessons',
                        icon: Icons.auto_awesome_rounded,
                        color: Color(0xFF0EA5E9),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String number;
  final String label;
  final String sublabel;
  final IconData icon;
  final Color color;

  const _StatItem({
    required this.number,
    required this.label,
    required this.sublabel,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 12),
        Text(
          number,
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w900,
            letterSpacing: -1,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : const Color(0xFF0F172A),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          sublabel,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12,
            color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
          ),
        ),
      ],
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  const _VerticalDivider();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: 1,
      height: 60,
      color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.08),
    );
  }
}
