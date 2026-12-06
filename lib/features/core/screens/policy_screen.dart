import 'package:flutter/material.dart';
import 'package:lingua_leap/app/theme/theme.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class PolicyScreen extends StatelessWidget {
  final bool isPrivacyPolicy; // true for Privacy Policy, false for Terms of Service

  const PolicyScreen({super.key, this.isPrivacyPolicy = true});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(isPrivacyPolicy ? 'Privacy Policy' : 'Terms of Service'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: AppTheme.scaffoldBackground(isDark ? ThemeMode.dark : ThemeMode.light),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          isPrivacyPolicy ? Icons.privacy_tip_outlined : Icons.description_outlined,
                          size: 32,
                          color: AppTheme.accentColor,
                        ),
                        const SizedBox(width: 16),
                        Text(
                          isPrivacyPolicy ? 'LinguaLeap Privacy Policy' : 'LinguaLeap Terms of Service',
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Last updated: November 2025',
                      style: TextStyle(
                        color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                        fontSize: 14,
                      ),
                    ),
                    const Divider(height: 32),
                    if (isPrivacyPolicy) ..._buildPrivacyContent(isDark) else ..._buildTermsContent(isDark),
                    const SizedBox(height: 48),
                    Center(
                      child: ShadButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Back'),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildPrivacyContent(bool isDark) {
    return [
      _sectionTitle('1. Introduction & Overview'),
      _sectionBody(
        'LinguaLeap ("we", "our", or "us") is dedicated to protecting your privacy and complying with Apple App Store and Google Play Store standards. This Privacy Policy explains how we collect, use, disclose, and safeguard your information when you use our mobile application, web application, and related AI language learning services.',
      ),
      _sectionTitle('2. Information We Collect'),
      _sectionBody(
        '• Account Information: When you sign up via Google, Apple, or email, we collect your name, email address, and profile picture.\n'
        '• Voice & Audio Data: To provide real-time AI speech evaluation and pronunciation training, audio is recorded during active voice sessions and processed via Gemini AI.\n'
        '• Usage & Progress Data: Language learning progress, streak counts, quiz scores, and chat messages.\n'
        '• Device & Diagnostic Data: Device identifiers, crash logs, and performance metrics.',
      ),
      _sectionTitle('3. How We Use Your Information'),
      _sectionBody(
        'We use the collected information to:\n'
        '• Provide and personalize AI-powered language interactions and real-time voice feedback.\n'
        '• Manage user accounts, social classrooms, and global matchmaking.\n'
        '• Process subscription purchases and in-app transactions via secure payment providers (RevenueCat, Apple App Store, Google Play).\n'
        '• Send critical push notifications regarding learning reminders and social match updates.',
      ),
      _sectionTitle('4. Data Sharing & Third-Party Services'),
      _sectionBody(
        'We do not sell your personal data. We share data only with trusted service providers necessary to operate LinguaLeap:\n'
        '• Firebase (Google Cloud): Authentication, Cloud Firestore database, Cloud Messaging, and Cloud Storage.\n'
        '• Google Cloud / Gemini AI: Secure processing of text and speech for language tutoring.\n'
        '• RevenueCat: Subscription and in-app purchase management.',
      ),
      _sectionTitle('5. Data Retention & Account Deletion'),
      _sectionBody(
        'You may request the deletion of your account and associated personal data at any time directly within the app settings (Profile > Delete Account) or by contacting our support team at support@lingualeap.ng. Upon request, all personally identifiable data is permanently removed.',
      ),
      _sectionTitle('6. Children\'s Privacy'),
      _sectionBody(
        'LinguaLeap is not directed to children under the age of 13. We do not knowingly collect personal information from children under 13.',
      ),
      _sectionTitle('7. Contact Us'),
      _sectionBody(
        'If you have any questions or concerns regarding this Privacy Policy, please contact us at:\nEmail: support@lingualeap.ng',
      ),
    ];
  }

  List<Widget> _buildTermsContent(bool isDark) {
    return [
      _sectionTitle('1. Acceptance of Terms'),
      _sectionBody(
        'By downloading, accessing, or using LinguaLeap, you agree to be bound by these Terms of Service. If you do not agree to these terms, do not use our app or web platform.',
      ),
      _sectionTitle('2. User Accounts & Conduct'),
      _sectionBody(
        'You are responsible for maintaining the confidentiality of your account credentials. You agree not to engage in abusive, harassing, or inappropriate behavior in social classrooms and multiplayer language battles.',
      ),
      _sectionTitle('3. Subscriptions & In-App Purchases'),
      _sectionBody(
        'LinguaLeap offers premium features via auto-renewing subscriptions and one-time purchases. Payments are handled securely through the Apple App Store, Google Play Store, or RevenueCat. Subscriptions automatically renew unless canceled at least 24 hours before the end of the current period.',
      ),
      _sectionTitle('4. Intellectual Property'),
      _sectionBody(
        'All content, branding, AI models, UI design, and software code within LinguaLeap are the exclusive property of LinguaLeap and protected by intellectual property laws.',
      ),
      _sectionTitle('5. Limitation of Liability'),
      _sectionBody(
        'LinguaLeap is provided on an "as is" and "as available" basis. We do not guarantee uninterrupted AI availability or absolute accuracy of language translations.',
      ),
      _sectionTitle('6. Changes to Terms'),
      _sectionBody(
        'We reserve the right to modify these terms at any time. Continued use of LinguaLeap following any changes constitutes your acceptance of the revised terms.',
      ),
      _sectionTitle('7. Contact Information'),
      _sectionBody(
        'For support or legal inquiries, contact us at: support@lingualeap.ng',
      ),
    ];
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppTheme.accentColor,
        ),
      ),
    );
  }

  Widget _sectionBody(String body) {
    return Text(
      body,
      style: const TextStyle(
        fontSize: 15,
        height: 1.6,
      ),
    );
  }
}
