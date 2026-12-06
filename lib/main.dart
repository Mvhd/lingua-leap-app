import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:lingua_leap/features/web_landing/screens/web_landing_screen.dart';
import 'package:lingua_leap/providers/theme_provider.dart';
import 'package:lingua_leap/services/purchase_service.dart';
import 'package:provider/provider.dart';
import 'package:lingua_leap/firebase_options.dart';
import 'package:lingua_leap/features/auth/screens/auth_gate.dart';
import 'package:lingua_leap/providers/locale_provider.dart';
import 'package:lingua_leap/l10n/app_localizations.dart';
import 'package:lingua_leap/l10n/fallback_localizations.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:lingua_leap/features/auth/screens/onboarding_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

// main.dart
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint("Firebase initializeApp error: $e");
  }

  if (!kIsWeb) {
    try {
      await PurchaseService.initialize();
    } catch (e) {
      debugPrint("PurchaseService initialize error: $e");
    }

    try {
      if (kDebugMode) {
        await FirebaseAppCheck.instance.activate(
          providerAndroid: AndroidDebugProvider(),
          providerApple: AppleDebugProvider(debugToken: "1E06E850-6EA6-4F73-A206-32618CCDC65C"),
        );
      } else {
        await FirebaseAppCheck.instance.activate(
          providerAndroid: AndroidPlayIntegrityProvider(),
          providerApple: AppleDeviceCheckProvider(),
        );
      }
    } catch (e) {
      debugPrint("FirebaseAppCheck error: $e");
    }
  }
  runApp(const LinguaLeapApp());
}


class LinguaLeapApp extends StatelessWidget {
  const LinguaLeapApp({super.key});

  @override
  Widget build(BuildContext context) {

    return ChangeNotifierProvider(
      create: (_) => LocaleProvider(),
      child: Consumer<LocaleProvider>(
        builder: (context, localeProvider, _) {
          return ValueListenableBuilder<ThemeMode>(
            valueListenable: themeNotifier,
            builder: (context, currentMode, _) {
              return ShadApp(
                navigatorKey: navigatorKey,
                title: "LinguaLeap",
                debugShowCheckedModeBanner: false,

                // Shadcn themes
                theme: ShadThemeData(brightness: Brightness.light, colorScheme: const ShadZincColorScheme.light()),
                darkTheme: ShadThemeData(brightness: Brightness.dark, colorScheme: const ShadZincColorScheme.dark()),
                themeMode: currentMode,

                // Localization
                locale: localeProvider.locale,
                supportedLocales: L10n.all,
                localizationsDelegates: [
                  AppLocalizations.delegate,
                  const FallbackLocalizationDelegate(),
                  const FallbackCupertinoLocalizationDelegate(),
                  const FallbackWidgetsLocalizationDelegate(),
                ],
                localeResolutionCallback: (locale, supportedLocales) {
                  for (var supportedLocale in supportedLocales) {
                    if (supportedLocale.languageCode == locale?.languageCode) {
                      return supportedLocale;
                    }
                  }
                  return supportedLocales.first;
                },

                // Home screen
                home: kIsWeb
                    ? WebLandingScreen(
                        onLaunchWebApp: () {
                          navigatorKey.currentState?.push(
                            MaterialPageRoute(
                              builder: (_) => const AuthDecisionScreen(),
                            ),
                          );
                        },
                      )
                    : const AuthDecisionScreen(),
              );
            },
          );
        },
      ),
    );
  }
}

class AuthDecisionScreen extends StatefulWidget {
  const AuthDecisionScreen({super.key});

  @override
  State<AuthDecisionScreen> createState() => _AuthDecisionScreenState();
}

class _AuthDecisionScreenState extends State<AuthDecisionScreen> {
  Future<bool> _checkOnboardingStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('hasSeenOnboarding') ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _checkOnboardingStatus(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        final hasSeenOnboarding = snapshot.data ?? false;
        return hasSeenOnboarding ? const AuthGate() : const OnboardingScreen();
      },
    );
  }
}
