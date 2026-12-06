import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:lingua_leap/custom_widgets/show_prompt.dart';
import 'package:lingua_leap/features/auth/services/auth_service.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../../../app/theme/theme.dart';
import '../../../l10n/app_localizations.dart';
import '../../core/screens/main_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _authService = AuthService();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final _nameFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();
  final _confirmPasswordFocus = FocusNode();

  String? _nameError;
  String? _emailError;
  String? _passwordError;
  String? _confirmPasswordError;

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    _nameFocus.addListener(() {
      if (!_nameFocus.hasFocus) _validateName();
    });
    _emailFocus.addListener(() {
      if (!_emailFocus.hasFocus) _validateEmail();
    });
    _passwordFocus.addListener(() {
      if (!_passwordFocus.hasFocus) _validatePassword();
    });
    _confirmPasswordFocus.addListener(() {
      if (!_confirmPasswordFocus.hasFocus) _validateConfirmPassword();
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();

    _nameFocus.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _confirmPasswordFocus.dispose();

    super.dispose();
  }

  Future<void> _validateName() async {
    final name = _nameController.text.trim();
    final l10n = AppLocalizations.of(context)!;
    if (name.isEmpty) {
      setState(() => _nameError = l10n.usernameRequired);
      return;
    }

    final snapshot = await FirebaseFirestore.instance
        .collection('users')
        .where('username', isEqualTo: name)
        .get();

    if (snapshot.docs.isNotEmpty) {
      setState(() => _nameError = l10n.usernameTaken);
    } else {
      setState(() => _nameError = null);
    }
  }

  void _validateEmail() async {
    final email = _emailController.text.trim();
    final l10n = AppLocalizations.of(context)!;
    if (email.isEmpty) {
      setState(() => _emailError = l10n.emailRequired);
    } else if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email)) {
      setState(() => _emailError = l10n.invalidEmail);
    } else {
      setState(() => _emailError = null);
    }

    final snapshotEmail = await FirebaseFirestore.instance
        .collection('users')
        .where('email', isEqualTo: email)
        .get();
    if (snapshotEmail.docs.isNotEmpty) {
      setState(() => _emailError = l10n.emailExists);
    }
  }

  void _validatePassword() {
    final pass = _passwordController.text.trim();
    final l10n = AppLocalizations.of(context)!;
    if (pass.isEmpty) {
      setState(() => _passwordError = l10n.passwordRequired);
    } else if (pass.length < 6) {
      setState(() => _passwordError = l10n.passwordMinLength);
    } else {
      setState(() => _passwordError = null);
    }
  }

  void _validateConfirmPassword() {
    final l10n = AppLocalizations.of(context)!;
    final confirm = _confirmPasswordController.text.trim();
    if (confirm != _passwordController.text.trim()) {
      setState(() => _confirmPasswordError = l10n.passwordsDoNotMatch);
    } else {
      setState(() => _confirmPasswordError = null);
    }
  }

  Future<void> _register() async {
    await _validateName();
    _validateEmail();
    _validatePassword();
    _validateConfirmPassword();

    if (_nameError != null ||
        _emailError != null ||
        _passwordError != null ||
        _confirmPasswordError != null) {
      return;
    }

    setState(() => _isLoading = true);
    if(!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    try {
      await _authService.signUpWithEmail(
        _emailController.text.trim(),
        _passwordController.text.trim(),
        _nameController.text.trim(),
      );

      if (mounted) {
        ShowPromptPopup.show(
          context: context,
          title: l10n.messageTitle,
          message: l10n.registrationSuccessMessage,
          onConfirm: () {
            // Force navigation to MainScreen and clear the stack
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const MainScreen()),
              (route) => false,
            );
          },
        );
      }
    } catch (e) {
      if (mounted) {
        ShowPromptPopup.show(
          context: context,
          title: l10n.errorTitle,
          message: e.toString(),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _signInWithGoogle() async {
    setState(() => _isLoading = true);
    final l10n = AppLocalizations.of(context)!;
    try {
      await _authService.signInWithGoogle();
      if (mounted) {
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    } catch (e) {
      if (mounted) {
        ShowPromptPopup.show(
          context: context,
          title: l10n.errorTitle,
          message: e.toString(),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _signInWithApple() async {
    setState(() => _isLoading = true);
    final l10n = AppLocalizations.of(context)!;
    try {
      final credential = await _authService.signInWithApple();
      if (credential == null) {
        return; // User cancelled
      }
      if (mounted) {
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    } catch (e) {
      if (mounted) {
        ShowPromptPopup.show(
          context: context,
          title: l10n.errorTitle,
          message: e.toString(),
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
                  Text(
                    l10n.joinLinguaLeap,
                    textAlign: TextAlign.center,
                    style: ShadTheme.of(context).textTheme.h3,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.joinSubtitle,
                    textAlign: TextAlign.center,
                    style: ShadTheme.of(context).textTheme.p,
                  ),
                  const SizedBox(height: 32),

                  // Username
                  ShadInput(
                    controller: _nameController,
                    placeholder: Text(l10n.fullNamePlaceholder),
                    leading: const Icon(Icons.person_outline),
                    // errorText: _nameError,
                  ),
                  if (_nameError != null) Text(_nameError!,style: const TextStyle(color: Colors.red),),

                  const SizedBox(height: 16),

                  // Email
                  ShadInput(
                    controller: _emailController,
                    placeholder: Text(l10n.emailLabel),
                    leading: const Icon(Icons.email_outlined),
                    keyboardType: TextInputType.emailAddress,
                    // errorText: _emailError,
                  ),
                  if (_emailError != null) Text(_emailError!,style: const TextStyle(color: Colors.red),),

                  const SizedBox(height: 16),

                  // Password
                  ShadInput(
                    controller: _passwordController,
                    placeholder: Text(l10n.passwordLabel),
                    leading: const Icon(Icons.lock_outline),
                    obscureText: true,
                    // errorText: _passwordError,
                  ),
                  if (_passwordError != null) Text(_passwordError!,style: const TextStyle(color: Colors.red),),

                  const SizedBox(height: 16),

                  // Confirm Password
                  ShadInput(
                    controller: _confirmPasswordController,
                    placeholder: Text(l10n.passwordLabel), // Using passwordLabel for confirm as well if no specific one
                    leading: const Icon(Icons.lock_outline),
                    obscureText: true,
                    // errorText: _confirmPasswordError,
                  ),
                  if (_confirmPasswordError != null) Text(_confirmPasswordError!,style: const TextStyle(color: Colors.red),),

                  const SizedBox(height: 32),

                  // Create Account Button
                  ShadButton(
                    onPressed: _isLoading ? null : _register,
                    child: _isLoading
                        ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2,color:AppTheme.accentColor),
                    )
                        : Text(l10n.createAccountButton),
                  ),
                  const SizedBox(height: 24),

                  // Social Login
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(l10n.joinWith),
                      const SizedBox(width: 10),
                      _socialButton(
                        iconPath: 'assets/images/google_logo.svg',
                        onTap: _isLoading ? () {} : _signInWithGoogle,
                      ),
                      const SizedBox(width: 10),
                      _socialButton(
                        icon: const Icon(Icons.apple, size: 28),
                        onTap: _isLoading ? () {} : _signInWithApple,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Already have account?
                  ShadButton.ghost(
                    onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
                    child: Text.rich(
                      TextSpan(
                        text: l10n.alreadyHaveAccount,
                        children: [
                          TextSpan(
                            text: l10n.logIn,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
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

  Widget _socialButton({
    String? iconPath,
    Widget? icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: ShadTheme.of(context).colorScheme.secondary,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: iconPath != null 
              ? SvgPicture.asset(iconPath, height: 24, width: 24)
              : icon ?? const SizedBox.shrink(),
        ),
      ),
    );
  }
}