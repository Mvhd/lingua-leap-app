import 'dart:math' as math;
import 'package:flutter/material.dart';

/// An animatic glowing background with floating gradient orbs and ambient light mesh.
class AnimatedBackground extends StatefulWidget {
  final Widget child;

  const AnimatedBackground({super.key, required this.child});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 15),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final progress = _controller.value;
        final angle = progress * 2 * math.pi;

        return Stack(
          children: [
            // Ambient base fill
            Positioned.fill(
              child: Container(
                color: isDark
                    ? const Color(0xFF090D16)
                    : const Color(0xFFF8FAFC),
              ),
            ),

            // Top-Right Glowing Orb
            Positioned(
              top: -120 + math.sin(angle) * 40,
              right: -100 + math.cos(angle) * 50,
              child: Container(
                width: 450,
                height: 450,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: isDark
                        ? [
                            const Color(0xFF6366F1).withValues(alpha: 0.25),
                            const Color(0xFF8B5CF6).withValues(alpha: 0.10),
                            Colors.transparent,
                          ]
                        : [
                            const Color(0xFF818CF8).withValues(alpha: 0.20),
                            const Color(0xFFC084FC).withValues(alpha: 0.08),
                            Colors.transparent,
                          ],
                  ),
                ),
              ),
            ),

            // Center-Left Glowing Orb
            Positioned(
              top: 300 + math.cos(angle * 1.3) * 60,
              left: -150 + math.sin(angle * 0.8) * 40,
              child: Container(
                width: 500,
                height: 500,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: isDark
                        ? [
                            const Color(0xFF0EA5E9).withValues(alpha: 0.20),
                            const Color(0xFF06B6D4).withValues(alpha: 0.08),
                            Colors.transparent,
                          ]
                        : [
                            const Color(0xFF38BDF8).withValues(alpha: 0.18),
                            const Color(0xFF22D3EE).withValues(alpha: 0.06),
                            Colors.transparent,
                          ],
                  ),
                ),
              ),
            ),

            // Bottom-Right Accent Orb
            Positioned(
              bottom: 100 + math.sin(angle * 0.7) * 50,
              right: -80 + math.cos(angle * 1.1) * 30,
              child: Container(
                width: 400,
                height: 400,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: isDark
                        ? [
                            const Color(0xFFEC4899).withValues(alpha: 0.18),
                            const Color(0xFFF43F5E).withValues(alpha: 0.06),
                            Colors.transparent,
                          ]
                        : [
                            const Color(0xFFF472B6).withValues(alpha: 0.15),
                            const Color(0xFFFB7185).withValues(alpha: 0.05),
                            Colors.transparent,
                          ],
                  ),
                ),
              ),
            ),

            // Content layer
            widget.child,
          ],
        );
      },
    );
  }
}
