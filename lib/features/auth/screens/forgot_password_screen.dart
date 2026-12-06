import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:lingua_leap/custom_widgets/show_pop_up.dart';
import 'package:lingua_leap/features/auth/services/auth_service.dart';
import '../../../app/theme/theme.dart';
import '../../../l10n/app_localizations.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _authService = AuthService();
  final _emailController = TextEditingController();
  final _emailFocus = FocusNode();

  String? _emailError;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _emailFocus.dispose();
    super.dispose();
  }

  void _validateEmail() {
    final email = _emailController.text.trim();
    if (email.isEmpty) {
      setState(() => _emailError = "Email is required");
    } else if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email)) {
      setState(() => _emailError = "Invalid email address");
    } else {
      setState(() => _emailError = null);
    }
  }

  Future<void> _sendResetLink() async {
    _validateEmail();
    if (_emailError != null) return;

    setState(() => _isLoading = true);
    try {
      final email = _emailController.text.trim();
      await _authService.sendPasswordResetEmail(email);

      if (mounted) {
        ShadToaster.of(context).show(
          ShadToast(
            title: const Text("Success"),
            description: const Text("Password reset email sent! Please check your inbox."),
            backgroundColor: Colors.green.shade100,
          ),
        );
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) {
            Navigator.of(context).pop();
          }
        });
      }
    } catch (e) {
      if (mounted) {
        showMessagePop(
          context,
          e.toString().replaceFirst('Exception: ', ''),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Logo
                  SvgPicture.asset(
                    'assets/images/logo.svg',
                    height: 80,
                    colorFilter: const ColorFilter.mode(
                      AppTheme.accentColor,
                      BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Title
                  Text(
                    l10n.forgotPasswordTitle,
                    textAlign: TextAlign.center,
                    style: ShadTheme.of(context).textTheme.h4,
                  ),
                  const SizedBox(height: 8),

                  Text(
                    l10n.forgotPasswordDescription,
                    textAlign: TextAlign.center,
                    style: ShadTheme.of(context).textTheme.p,
                  ),
                  const SizedBox(height: 32),

                  // Email Field
                  ShadInput(
                    controller: _emailController,
                    focusNode: _emailFocus,
                    enabled: !_isLoading,
                    placeholder: Text(l10n.emailLabel),
                    leading: const Icon(Icons.email_outlined, size: 18),
                    keyboardType: TextInputType.emailAddress,
                    onChanged: (_) {
                      if (_emailError != null) setState(() => _emailError = null);
                    },
                  ),
                  if (_emailError != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      _emailError!,
                      style: const TextStyle(color: Colors.red, fontSize: 12),
                    ),
                  ],
                  const SizedBox(height: 24),

                  // Send Link Button
                  ShadButton(
                    onPressed: _isLoading ? null : _sendResetLink,
                    child: _isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppTheme.accentColor,
                            ),
                          )
                        : Text(l10n.sendResetLink),
                  ),
                  const SizedBox(height: 16),

                  // Back to Login
                  ShadButton.ghost(
                    onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
                    child: Text(
                      l10n.backToLogin,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
