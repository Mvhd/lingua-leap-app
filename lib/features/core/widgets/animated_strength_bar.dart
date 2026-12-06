import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AnimatedStrengthBar extends StatefulWidget {
  final double progress; // A value from 0.0 to 1.0
  const AnimatedStrengthBar({super.key, required this.progress});

  @override
  State<AnimatedStrengthBar> createState() => _AnimatedStrengthBarState();
}

class _AnimatedStrengthBarState extends State<AnimatedStrengthBar> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800), // Animation speed
      vsync: this,
    );
    // The Tween defines the range of the animation. We start at 0 and go to the current progress.
    _animation = Tween<double>(begin: 0, end: widget.progress).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant AnimatedStrengthBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.progress != oldWidget.progress) {
      // If the progress value changes, create a new animation from the old value to the new one.
      _animation = Tween<double>(begin: oldWidget.progress, end: widget.progress).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
      );
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Language Strength: ${(100 * _animation.value).toStringAsFixed(0)}%',
              style: ShadTheme.of(context).textTheme.h4,
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: _animation.value,
                minHeight: 12,
                backgroundColor: Colors.grey.shade300,
                valueColor: AlwaysStoppedAnimation<Color>(ShadTheme.of(context).colorScheme.primary),
              ),
            ),
          ],
        );
      },
    );
  }
}