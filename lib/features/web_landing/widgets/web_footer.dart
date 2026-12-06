import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:lingua_leap/features/core/screens/policy_screen.dart';

class WebFooter extends StatelessWidget {
  final VoidCallback? onScrollToTop;
  final VoidCallback? onScrollToFeatures;
  final VoidCallback? onScrollToVoice;
  final VoidCallback? onScrollToClassrooms;
  final VoidCallback? onScrollToLanguages;
  final VoidCallback? onScrollToAbout;
  final VoidCallback? onScrollToContact;
  final VoidCallback? onLaunchWebApp;

  const WebFooter({
    super.key,
    this.onScrollToTop,
    this.onScrollToFeatures,
    this.onScrollToVoice,
    this.onScrollToClassrooms,
    this.onScrollToLanguages,
    this.onScrollToAbout,
    this.onScrollToContact,
    this.onLaunchWebApp,
  });

  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    try {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 850;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF030712) : const Color(0xFF0F172A),
        border: Border(
          top: BorderSide(
            color: Colors.white.withValues(alpha: 0.1),
          ),
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth > 900 ? 64 : 24,
        vertical: 48,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: Column(
            children: [
              if (isMobile)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _BrandInfo(onLaunchWebApp: onLaunchWebApp),
                    const SizedBox(height: 32),
                    _FooterNavLinks(
                      onScrollToFeatures: onScrollToFeatures,
                      onScrollToVoice: onScrollToVoice,
                      onScrollToClassrooms: onScrollToClassrooms,
                      onScrollToLanguages: onScrollToLanguages,
                      onScrollToAbout: onScrollToAbout,
                      onScrollToContact: onScrollToContact,
                    ),
                    const SizedBox(height: 32),
                    _StoreLinks(onLaunchStore: _launchURL),
                    const SizedBox(height: 32),
                    const _LegalLinks(),
                  ],
                )
              else
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: _BrandInfo(onLaunchWebApp: onLaunchWebApp),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      flex: 3,
                      child: _FooterNavLinks(
                        onScrollToFeatures: onScrollToFeatures,
                        onScrollToVoice: onScrollToVoice,
                        onScrollToClassrooms: onScrollToClassrooms,
                        onScrollToLanguages: onScrollToLanguages,
                        onScrollToAbout: onScrollToAbout,
                        onScrollToContact: onScrollToContact,
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      flex: 3,
                      child: _StoreLinks(onLaunchStore: _launchURL),
                    ),
                    const SizedBox(width: 24),
                    const Expanded(
                      flex: 3,
                      child: _LegalLinks(),
                    ),
                  ],
                ),

              const SizedBox(height: 40),

              Divider(color: Colors.white.withValues(alpha: 0.1)),

              const SizedBox(height: 24),

              // Bottom bar
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      '© 2025 LinguaLeap. Powered by Gemini AI. All rights reserved.',
                      style: TextStyle(
                        color: Color(0xFF94A3B8),
                        fontSize: 13,
                      ),
                    ),
                  ),

                  // Back to top button
                  if (onScrollToTop != null)
                    IconButton.filledTonal(
                      onPressed: onScrollToTop,
                      tooltip: 'Back to Top',
                      icon: const Icon(Icons.arrow_upward_rounded, size: 18),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white.withValues(alpha: 0.1),
                        foregroundColor: Colors.white,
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

class _BrandInfo extends StatelessWidget {
  final VoidCallback? onLaunchWebApp;

  const _BrandInfo({this.onLaunchWebApp});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: const LinearGradient(
                  colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                ),
              ),
              child: const Icon(Icons.rocket_launch_rounded, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 10),
            const Text(
              'LinguaLeap',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        const Text(
          'Transforming language study into an addictive social team sport with real-time Gemini AI voice battles and global matchmaking.',
          style: TextStyle(
            color: Color(0xFF94A3B8),
            fontSize: 14,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 16),
        if (onLaunchWebApp != null)
          TextButton.icon(
            onPressed: onLaunchWebApp,
            icon: const Icon(Icons.open_in_new_rounded, size: 16, color: Color(0xFF818CF8)),
            label: const Text(
              'Launch LinguaLeap Web App',
              style: TextStyle(color: Color(0xFF818CF8), fontWeight: FontWeight.bold),
            ),
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              alignment: Alignment.centerLeft,
            ),
          ),
      ],
    );
  }
}

class _FooterNavLinks extends StatelessWidget {
  final VoidCallback? onScrollToFeatures;
  final VoidCallback? onScrollToVoice;
  final VoidCallback? onScrollToClassrooms;
  final VoidCallback? onScrollToLanguages;
  final VoidCallback? onScrollToAbout;
  final VoidCallback? onScrollToContact;

  const _FooterNavLinks({
    this.onScrollToFeatures,
    this.onScrollToVoice,
    this.onScrollToClassrooms,
    this.onScrollToLanguages,
    this.onScrollToAbout,
    this.onScrollToContact,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'EXPLORE APP',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 13,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 16),
        _FooterLink(text: 'Personalized AI Lessons', onTap: onScrollToFeatures),
        _FooterLink(text: 'Real-Time Voice Validation', onTap: onScrollToVoice),
        _FooterLink(text: 'Social Classrooms & Chat', onTap: onScrollToClassrooms),
        _FooterLink(text: '29+ Supported Languages', onTap: onScrollToLanguages),
        _FooterLink(text: 'About LinguaLeap', onTap: onScrollToAbout),
        _FooterLink(text: 'Contact Support', onTap: onScrollToContact),
      ],
    );
  }
}

class _StoreLinks extends StatelessWidget {
  final Function(String) onLaunchStore;

  const _StoreLinks({required this.onLaunchStore});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'GET MOBILE APP',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 13,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 16),
        _FooterLink(
          text: '🍏 App Store for iOS',
          onTap: () => onLaunchStore('https://apps.apple.com/app/lingualeap/id6739000000'),
        ),
        _FooterLink(
          text: '🤖 Google Play for Android',
          onTap: () => onLaunchStore('https://play.google.com/store/apps/details?id=ng.lingualeap.app'),
        ),
        _FooterLink(
          text: '📱 Bundle ID: ng.lingualeap.app',
          onTap: null,
        ),
      ],
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;

  const _FooterLink({required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Text(
            text,
            style: const TextStyle(
              color: Color(0xFF94A3B8),
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}

class _LegalLinks extends StatelessWidget {
  const _LegalLinks();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'LEGAL & COMPLIANCE',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 13,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 16),
        _FooterLink(
          text: '🔒 Privacy Policy',
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const PolicyScreen(isPrivacyPolicy: true)),
          ),
        ),
        _FooterLink(
          text: '📄 Terms of Service',
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const PolicyScreen(isPrivacyPolicy: false)),
          ),
        ),
        _FooterLink(
          text: '🛡️ Apple & Google Standards',
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const PolicyScreen(isPrivacyPolicy: true)),
          ),
        ),
      ],
    );
  }
}

extension ColorExtensionFooter on Colors {
  static const Color slate400 = Color(0xFF94A3B8);
}
