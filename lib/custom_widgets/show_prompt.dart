import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class ShowPromptPopup {
  static Future<void> show({
    required BuildContext context,
    String? title,
    String? message,
    String confirmText = "OK",
    String cancelText = "Cancel",
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
  }) {
    return showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "Popup",
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (context, anim1, anim2) {
        return Align(
          alignment: Alignment.center,
          child: ShadCard(
            width: MediaQuery.sizeOf(context).width * 0.8,
            radius: BorderRadius.circular(20),
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title != null)
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: ShadTheme.of(context).textTheme.h4,
                  ),
                const Divider(),
                if (title != null) const SizedBox(height: 12),
                if (message != null)
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: ShadTheme.of(context).textTheme.p,
                  ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ShadButton.ghost(
                      onPressed: () {
                        Navigator.of(context).pop(false);
                        if (onCancel != null) onCancel();
                      },
                      child: Text(cancelText),
                    ),
                    const SizedBox(width: 8),
                    ShadButton(
                      onPressed: () {
                        Navigator.of(context).pop(true);
                        if (onConfirm != null) onConfirm();
                      },
                      child: Text(confirmText),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return ScaleTransition(
          scale: CurvedAnimation(parent: anim1, curve: Curves.easeOutBack),
          child: child,
        );
      },
    );
  }
}