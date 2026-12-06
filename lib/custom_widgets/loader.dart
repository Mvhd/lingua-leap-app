import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void showLoader(BuildContext context, {String message = 'Loading...'}) {
  showGeneralDialog(
    context: context,
    barrierDismissible: false,
    barrierLabel: "Dismiss",
    barrierColor: Colors.black54,
    transitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (context, animation, secondaryAnimation) {
      final size = MediaQuery.sizeOf(context);
      final shortestSide = size.shortestSide;

      // Responsive card size
      final cardWidth = shortestSide * 0.6; // scales by device size
      final cardHeight = shortestSide * 0.45;

      return Center(
        child: ShadCard(
          width: cardWidth.clamp(200, 300),  // min 200px, max 300px
          height: cardHeight.clamp(120, 200),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(
                width: 48,
                height: 48,
                child: Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 4,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Text(
                  message,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(parent: animation, curve: Curves.easeOut);
      return FadeTransition(
        opacity: curved,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.95, end: 1.0).animate(curved),
          child: child,
        ),
      );
    },
  );
}
