import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../l10n/app_localizations.dart';
import '../main.dart';

/// A robust async loader that auto-closes when the task finishes.
/// Refactored for maximum reliability and guaranteed dismissal.
Future<T?> showLoaderUntil<T>(
  BuildContext context,
  Future<T> future, {
  String? message,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final displayMessage = message ?? l10n.loading;

  final Completer<T?> completer = Completer<T?>();
  bool isFinished = false;
  
  // Track the dialog navigator so we can pop it correctly
  NavigatorState? dialogNavigator;

  // Function to safely dismiss the loader and resolve the future
  void finish([T? value]) {
    if (isFinished) return;
    isFinished = true;

    debugPrint("LOADER: Internal finish called. Value: $value");
    
    // Resolve the future for the caller
    if (!completer.isCompleted) {
      completer.complete(value);
    }

    // Dismiss the dialog
    // We try multiple ways to ensure it's gone
    if (dialogNavigator != null && dialogNavigator!.mounted) {
       debugPrint("LOADER: Popping via captured navigator.");
       dialogNavigator!.pop();
    } else if (navigatorKey.currentState != null && navigatorKey.currentState!.mounted) {
       debugPrint("LOADER: Fallback pop via navigatorKey.");
       if (navigatorKey.currentState!.canPop()) {
         navigatorKey.currentState!.pop();
       }
    }
  }

  // Show the loader dialog
  unawaited(showGeneralDialog(
    context: context,
    useRootNavigator: true,
    barrierDismissible: false,
    barrierLabel: l10n.dismiss,
    barrierColor: Colors.black54,
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (dContext, animation, secondaryAnimation) {
      dialogNavigator = Navigator.of(dContext);
      
      return PopScope(
        canPop: false,
        child: Center(
          child: ShadCard(
            width: 280,
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(
                  width: 48,
                  height: 48,
                  child: CircularProgressIndicator(strokeWidth: 4),
                ),
                const SizedBox(height: 24),
                Text(
                  displayMessage,
                  textAlign: TextAlign.center,
                  style: ShadTheme.of(dContext).textTheme.h4.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 32),
                ShadButton.outline(
                  width: double.infinity,
                  onPressed: () {
                    debugPrint("LOADER: User cancelled.");
                    finish(null);
                  },
                  child: Text(
                    l10n.cancel.toUpperCase(),
                    style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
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
          scale: Tween<double>(begin: 0.95, end: 1.0).animate(curved),
          child: child,
        ),
      );
    },
  ));

  // Link the provided future to our finisher
  future.then((value) {
    // Success path - ensure dialog has built
    Future.delayed(const Duration(milliseconds: 400), () => finish(value));
  }).catchError((e) {
    // Error path
    debugPrint("LOADER TASK ERROR: $e");
    finish(null);

    final toastContext = navigatorKey.currentContext ?? context;
    if (toastContext.mounted) {
      ShadToaster.of(toastContext).show(
        ShadToast(
          title: Text(l10n.errorTitle),
          description: Text(e.toString()),
          backgroundColor: Colors.redAccent.shade100,
        ),
      );
    }
  });

  return completer.future;
}
