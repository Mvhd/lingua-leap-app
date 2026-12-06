import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void showMessagePop(BuildContext context, String text) {
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: "Dismiss",
    barrierColor: Colors.black54, // background dim
    transitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (context, animation, secondaryAnimation) {
      return Center(
        child: ShadDialog(
          closeIcon: ShadIconButton.ghost(icon: Icon(LucideIcons.x),),
          removeBorderRadiusWhenTiny: false,
          constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.8),
          radius: BorderRadius.circular(16),
          title: Text(
            'Message!',
            textAlign: TextAlign.center,
            style: ShadTheme.of(context).textTheme.h4,
          ),
          actions: [
            ShadButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
          child: Container(
            margin: const EdgeInsets.all(16),
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: ShadTheme.of(context).textTheme.p,
            ),
          ),
        ),
      );
    },
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(parent: animation, curve: Curves.easeOut);
      return FadeTransition(
        opacity: curved,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.9, end: 1.0).animate(curved),
          child: child,
        ),
      );
    },
  );
}