import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lingua_leap/app/theme/theme.dart';
import 'package:lingua_leap/custom_widgets/show_pop_up.dart';
import 'package:lingua_leap/features/auth/screens/forgot_password_screen.dart';
import 'package:lingua_leap/features/auth/screens/register_screen.dart';
import 'package:lingua_leap/features/auth/services/auth_service.dart';
import 'package:lingua_leap/models/language_model.dart';
import 'package:lingua_leap/services/language_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../custom_widgets/show_prompt.dart';
import 'package:lingua_leap/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../../../providers/theme_provider.dart';
import '../../../providers/locale_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _authService = AuthService();
  final _languageService = LanguageService();

  // Controllers
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // FocusNodes
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();

  // Error messages
  String? _emailError;
  String? _passwordError;

  bool _isLoading = false;
  List<Language> _supportedLanguages = [];

  @override
  void initState() {
    super.initState();
    _loadLoginInfo();
    _loadLanguages();
    _emailController.addListener(() => _saveLoginInfo(_emailController.text, _passwordController.text));
    _passwordController.addListener(() => _saveLoginInfo(_emailController.text, _passwordController.text));
    _emailFocus.addListener(() {
      if (!_emailFocus.hasFocus) _validateEmail(showPopup: false);
    });
    _passwordFocus.addListener(() {
      if (!_passwordFocus.hasFocus) _validatePassword(showPopup: false);
    });
  }

  Future<void> _loadLanguages() async {
    try {
      final langs = await _languageService.getSupportedLanguages();
      if (mounted) {
        setState(() {
          // Show all languages from Firestore
          _supportedLanguages = langs;
        });
      }
    } catch (e) {
      debugPrint("Error loading languages: $e");
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  Future<void> _loadLoginInfo() async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString('email');
    final password = prefs.getString('password');
    if (email != null && password != null) {
      _emailController.text = email;
      _passwordController.text = password;
    }
  }

  Future<void> _saveLoginInfo(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('email', email);
    await prefs.setString('password', password);
  }

  void _validateEmail({bool showPopup = true}) {
    final email = _emailController.text.trim();
    if (email.isEmpty) {
      setState(() => _emailError = "Email is required");
      //showMessagePop(context, _emailError!);
    } else
   if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email)) {
      setState(() => _emailError = "Invalid email address");
      //showMessagePop(context, _emailError!);
    } else {
      setState(() => _emailError = null);
      //if (showPopup) ShowPromptPopup.show(title: 'Error', message:"email field can't be empty", context: context);
    }
  }

  void _validatePassword({bool showPopup = true}) {
    final password = _passwordController.text.trim();
    if(password.isEmpty) {
      setState(() => _passwordError = "Password is required");
      //showMessagePop(context, _passwordError!);
    }else
    if (password.length < 6&&password.isNotEmpty) {
      setState(() => _passwordError = "Password must be at least 6 characters");
      //showMessagePop(context, _passwordError!);
    } else {
      setState(() => _passwordError = null);
      //if (showPopup) ShowPromptPopup.show(title: 'Error', message:"password field can't be empty", context: context);
    }
  }

  Future<void> _login() async {
      _validateEmail();
    _validatePassword();
    if (_emailError != null || _passwordError != null) return;

    setState(() => _isLoading = true);
    try {
      final email = _emailController.text.trim();
      final password = _passwordController.text.trim();
      await _authService.signInWithEmail(
        email,
        password,
      );
      await _saveLoginInfo(email, password);
      TextInput.finishAutofillContext();
      
      // We don't need to push MainScreen here. 
      // AuthGate will detect the state change and switch automatically.
    } catch (e) {
      if (mounted) {
        showMessagePop(
          context, e.toString().replaceFirst('Exception: ', ''));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _signInWithGoogle() async {
    setState(() => _isLoading = true);
    try {
      await _authService.signInWithGoogle();
      // AuthGate will handle navigation
    } catch (e) {
      mounted
          ? ShowPromptPopup.show(
          title: 'Error', message: e.toString(), context: context)
          : _showErrorSnackBar(e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _signInWithApple() async {
    setState(() => _isLoading = true);
    try {
      final credential = await _authService.signInWithApple();
      if (credential == null) {
        return; // User cancelled
      }
      // AuthGate will handle navigation
    } catch (e) {
      mounted
          ? ShowPromptPopup.show(
          title: 'Error', message: e.toString(), context: context)
          : _showErrorSnackBar(e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showErrorSnackBar(String message) {
    if (mounted) {
      ShadToaster.of(context).show(
        ShadToast(
          title: Text(AppLocalizations.of(context)!.messageTitle),
          description: Text(message.replaceFirst('Exception: ', '')),
          backgroundColor: Colors.redAccent.shade100,
        ),
      );
    }
  }

  void _navigateToRegister() =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const RegisterScreen()));

  void _navigateToForgotPassword() =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ForgotPasswordScreen()));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (l10n == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final currentLocale = Provider.of<LocaleProvider>(context).locale;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
                SafeArea(
                  child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 500),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Stack(
                        children:[
                          Positioned(
                            top: 0,
                            left: 0,
                            child: _supportedLanguages.isEmpty 
                              ? const SizedBox(width: 30, height: 30, child: CircularProgressIndicator(strokeWidth: 2))
                              : ShadSelect<Locale>(
                                  minWidth: 120,
                                  initialValue: currentLocale,
                                  options: _supportedLanguages.map((lang) => ShadOption(
                                    value: Locale(lang.code),
                                    child: Text('${lang.flag} ${lang.name}'),
                                  )).toList(),
                                  selectedOptionBuilder: (context, value) => Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(Icons.language, size: 16),
                                      const SizedBox(width: 8),
                                      Text(value.languageCode.toUpperCase(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                                    ],
                                  ),
                                  onChanged: (Locale? newLocale) {
                                    if (newLocale != null) {
                                      Provider.of<LocaleProvider>(context, listen: false).setLocale(newLocale);
                                    }
                                  },
                                ),
                          ),
                          AutofillGroup(
                            child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const SizedBox(height: 60),
                              SvgPicture.asset(
                                'assets/images/logo.svg',
                                height: 80,
                                colorFilter: const ColorFilter.mode(
                                    AppTheme.accentColor, BlendMode.srcIn),
                              ),
                              const SizedBox(height: 24),
                              Text(
                                l10n.welcomeBack,
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                l10n.loginToContinue,
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 32),
                                            
                              // Email Field
                              ShadInput(
                                controller: _emailController,
                                focusNode: _emailFocus,
                                enabled: !_isLoading,
                                placeholder: Text(l10n.emailLabel),
                                keyboardType: TextInputType.emailAddress,
                                leading: const Icon(Icons.email_outlined, size: 18),
                                autofillHints: const [AutofillHints.email],
                                // error: _emailError,
                              ),
                              if(_emailError != null) Text(_emailError!,style: const TextStyle(color: Colors.red),),
                              const SizedBox(height: 16),
                                            
                              // Password Field
                              ShadInput(
                                controller: _passwordController,
                                focusNode: _passwordFocus,
                                enabled: !_isLoading,
                                placeholder: Text(l10n.passwordLabel),
                                obscureText: true,
                                leading: const Icon(Icons.lock_outline, size: 18),
                                autofillHints: const [AutofillHints.password],
                                //error: _passwordError,
                              ),
                              if(_passwordError != null) Text(_passwordError!,style: const TextStyle(color: Colors.red),),
                                            
                              Align(
                                alignment: Alignment.centerRight,
                                child: ShadButton.ghost(
                                  onPressed:
                                  _isLoading ? null : _navigateToForgotPassword,
                                  child: Text(l10n.forgotPassword),
                                ),
                              ),
                              const SizedBox(height: 16),
                                            
                              // Login Button
                              ShadButton(
                                onPressed: _isLoading ? null : _login,
                                child: _isLoading
                                    ? const SizedBox(
                                  height: 20,   // controls the spinner size
                                  width: 20,
                                  child: CircularProgressIndicator(strokeWidth: 2,color: AppTheme.accentColor,),
                                )
                                    : Text(l10n.loginButton.toUpperCase()),
                              ),
                              const SizedBox(height: 20),
                                            
                              Row(children: [
                                const Expanded(child: Divider(thickness: 1)),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                  child: Text(
                                    l10n.continueWith,
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                                ),
                                const Expanded(child: Divider(thickness: 1)),
                              ]),
                                            
                              const SizedBox(height: 16),
                                            
                              // Social Buttons
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  _socialButton(
                                    iconPath: 'assets/images/google_logo.svg',
                                    onTap: _isLoading ? () {} : _signInWithGoogle,
                                  ),
                                  const SizedBox(width: 20),
                                  _socialButton(
                                    icon: const Icon(Icons.apple, size: 24),
                                    onTap: _isLoading ? () {} : _signInWithApple,
                                  ),
                                ],
                              ),
                                            
                              const SizedBox(height: 24),
                              Row(
                                children: [
                                  ShadIconButton(
                                    height: 30,
                                    width: 30,
                                    icon: Icon(
                                      themeNotifier.value == ThemeMode.dark
                                          ? Icons.dark_mode
                                          : Icons.light_mode,
                                      size: 18,
                                    ),
                                    onPressed: () {
                                      themeNotifier.value =
                                      themeNotifier.value == ThemeMode.light
                                          ? ThemeMode.dark
                                          : ThemeMode.light;
                                    },
                                  ),
                                  Expanded(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Flexible(
                                          child: Text(
                                            l10n.dontHaveAccount,
                                            textAlign: TextAlign.end,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        ShadButton.link(
                                          onPressed: _isLoading ? null : _navigateToRegister,
                                          child: Text(
                                            l10n.signUp,
                                            style: const TextStyle(fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              )
                            ],
                                                    ),
                          ),]
                      ),
                    ),
                  ),
                  ),
                ),
          ],
        ),
      ),
    );
  }

  Widget _socialButton({
    String? iconPath,
    Widget? icon,
    required VoidCallback onTap,
  }) {
    return ShadButton.outline(
      onPressed: onTap,
      padding: EdgeInsets.zero,
      size: ShadButtonSize.lg,
      decoration: const ShadDecoration(
       shape: BoxShape.circle,
      ),
      child: Center(
        child: iconPath != null 
            ? SvgPicture.asset(iconPath, height: 20, width: 20)
            : icon ?? const SizedBox.shrink(),
      ),
    );
  }
}
