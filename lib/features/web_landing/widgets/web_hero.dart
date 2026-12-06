import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:lingua_leap/features/web_landing/widgets/web_store_cta.dart';

class WebHero extends StatefulWidget {
  final VoidCallback? onExploreFeatures;
  final VoidCallback? onLaunchWebApp;

  const WebHero({
    super.key,
    this.onExploreFeatures,
    this.onLaunchWebApp,
  });

  @override
  State<WebHero> createState() => _WebHeroState();
}

class _WebHeroState extends State<WebHero> with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 950;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 64 : 24,
        vertical: isDesktop ? 60 : 36,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: isDesktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Left Text Column
                    Expanded(
                      flex: 6,
                      child: _HeroTextContent(
                        onExploreFeatures: widget.onExploreFeatures,
                        onLaunchWebApp: widget.onLaunchWebApp,
                      ),
                    ),
                    const SizedBox(width: 48),
                    // Right Floating Mockup Card
                    Expanded(
                      flex: 5,
                      child: _HeroVisualMockup(pulseController: _pulseController),
                    ),
                  ],
                )
              : Column(
                  children: [
                    _HeroTextContent(
                      onExploreFeatures: widget.onExploreFeatures,
                      onLaunchWebApp: widget.onLaunchWebApp,
                    ),
                    const SizedBox(height: 48),
                    _HeroVisualMockup(pulseController: _pulseController),
                  ],
                ),
        ),
      ),
    );
  }
}

class _HeroTextContent extends StatelessWidget {
  final VoidCallback? onExploreFeatures;
  final VoidCallback? onLaunchWebApp;

  const _HeroTextContent({
    this.onExploreFeatures,
    this.onLaunchWebApp,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // AI Pill Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF6366F1).withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: const Color(0xFF6366F1).withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFF10B981),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                '🚀 Social Language Learning Powered by Gemini AI',
                style: TextStyle(
                  color: Color(0xFF6366F1),
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // Main Title
        RichText(
          text: TextSpan(
            style: TextStyle(
              fontSize: 46,
              height: 1.12,
              fontWeight: FontWeight.w900,
              letterSpacing: -1.2,
              color: isDark ? Colors.white : const Color(0xFF0F172A),
            ),
            children: [
              const TextSpan(text: 'Master Languages Through '),
              WidgetSpan(
                child: ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [Color(0xFF6366F1), Color(0xFFA855F7), Color(0xFFEC4899)],
                  ).createShader(bounds),
                  child: const Text(
                    'Real-Time AI Battles',
                    style: TextStyle(
                      fontSize: 46,
                      height: 1.12,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1.2,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const TextSpan(text: ' & Voice Coaching'),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Subtitle
        Text(
          'LinguaLeap turns language learning into an addictive team sport. Master 29+ languages with adaptive 10-day AI lessons, instant phonetic feedback, competitive voice arenas, and social classrooms.',
          style: TextStyle(
            fontSize: 17,
            height: 1.6,
            color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF475569),
          ),
        ),

        const SizedBox(height: 32),

        // Store CTA Buttons
        const WebStoreCtaButtons(
          isVerticalOnMobile: true,
          mainAxisAlignment: MainAxisAlignment.start,
        ),

        const SizedBox(height: 24),

        // Secondary actions & Web app option
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 16,
          runSpacing: 12,
          children: [
            if (onLaunchWebApp != null)
              OutlinedButton.icon(
                onPressed: onLaunchWebApp,
                icon: const Icon(Icons.language_rounded, size: 18),
                label: const Text('Try Web App Version'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF6366F1),
                  side: const BorderSide(color: Color(0xFF6366F1)),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            TextButton.icon(
              onPressed: onExploreFeatures,
              icon: const Icon(Icons.keyboard_arrow_down_rounded),
              label: const Text('Explore Features'),
              style: TextButton.styleFrom(
                foregroundColor: isDark ? Colors.grey[300] : const Color(0xFF475569),
              ),
            ),
          ],
        ),

        const SizedBox(height: 28),

        // Social Proof bar
        Row(
          children: [
            // Avatars
            SizedBox(
              width: 100,
              height: 32,
              child: Stack(
                children: const [
                  Positioned(left: 0, child: _AvatarCircle(color: Color(0xFF6366F1), text: 'ES')),
                  Positioned(left: 20, child: _AvatarCircle(color: Color(0xFFEC4899), text: 'FR')),
                  Positioned(left: 40, child: _AvatarCircle(color: Color(0xFF10B981), text: 'DE')),
                  Positioned(left: 60, child: _AvatarCircle(color: Color(0xFFF59E0B), text: 'JP')),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'Join learners mastering 29+ languages worldwide',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AvatarCircle extends StatelessWidget {
  final Color color;
  final String text;

  const _AvatarCircle({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _HeroVisualMockup extends StatelessWidget {
  final AnimationController pulseController;

  const _HeroVisualMockup({required this.pulseController});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnimatedBuilder(
      animation: pulseController,
      builder: (context, child) {
        final floatOffset = math.sin(pulseController.value * math.pi * 2) * 8;

        return Transform.translate(
          offset: Offset(0, floatOffset),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Main Device Glass Frame
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF1E293B).withValues(alpha: 0.9)
                      : Colors.white.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: isDark
                        ? const Color(0xFF6366F1).withValues(alpha: 0.3)
                        : const Color(0xFF6366F1).withValues(alpha: 0.15),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6366F1).withValues(alpha: 0.25),
                      blurRadius: 32,
                      offset: const Offset(0, 16),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Top Bar of Mockup
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF10B981).withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.circle, color: Color(0xFF10B981), size: 8),
                              SizedBox(width: 6),
                              Text(
                                'LIVE VOICE MATCH',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF10B981),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                        const Text(
                          'Round 3 / 5',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Target Sentence Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF0F172A) : const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isDark ? Colors.white10 : Colors.black12,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: const [
                              Text('🇪🇸 Spanish', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                              Spacer(),
                              Icon(Icons.volume_up_rounded, color: Color(0xFF6366F1), size: 20),
                            ],
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            '"¡Me encanta aprender idiomas con inteligencia artificial!"',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Translation: "I love learning languages with AI!"',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Audio Waveform Visualization
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.mic_rounded, color: Colors.white, size: 24),
                          const SizedBox(width: 12),
                          Expanded(
                            child: SizedBox(
                              height: 32,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: List.generate(18, (index) {
                                  final height = 8 + (math.sin(pulseController.value * math.pi * 2 + index * 0.4).abs() * 22);
                                  return Container(
                                    width: 3.5,
                                    height: height,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  );
                                }),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'Recording...',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Instant AI Phonetic Score Chip
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981).withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: const Color(0xFF10B981).withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        children: const [
                          Icon(Icons.check_circle_rounded, color: Color(0xFF10B981), size: 22),
                          SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Gemini AI Pronunciation Feedback',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF10B981),
                                  ),
                                ),
                                Text(
                                  'Phonetics Accuracy: 98% • Native Pitch Matched',
                                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '+150 XP',
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF10B981),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Floating Chip 1 (Top Right)
              Positioned(
                top: -18,
                right: -16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEC4899),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFEC4899).withValues(alpha: 0.4),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.emoji_events_rounded, color: Colors.white, size: 18),
                      SizedBox(width: 6),
                      Text(
                        'Group Leaderboard #1',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Floating Chip 2 (Bottom Left)
              Positioned(
                bottom: -18,
                left: -16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0EA5E9),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF0EA5E9).withValues(alpha: 0.4),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.translate_rounded, color: Colors.white, size: 18),
                      SizedBox(width: 6),
                      Text(
                        '29+ Languages & Transliteration',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
