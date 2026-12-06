import 'package:flutter/material.dart';
import 'package:lingua_leap/features/auth/services/user_service.dart';
import 'package:lingua_leap/l10n/app_localizations.dart';
import 'package:lingua_leap/services/language_service.dart';
import 'package:lingua_leap/features/monetization/screens/paywall_screen.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../../../app/theme/theme.dart';

class EditLanguagesScreen extends StatefulWidget {
  final String userId;
  final List<String> initialLanguages;
  final bool isPremium;

  const EditLanguagesScreen({
    super.key,
    required this.userId,
    required this.initialLanguages,
    required this.isPremium,
  });

  @override
  State<EditLanguagesScreen> createState() => _EditLanguagesScreenState();
}

class _EditLanguagesScreenState extends State<EditLanguagesScreen> {
  final UserService _userService = UserService();
  late Set<String> _selectedLanguages;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Initialize the selected languages from the user's current profile.
    // We normalize the names to remove flags if they exist (legacy support).
    _selectedLanguages = widget.initialLanguages.map((l) {
      if (l.contains(' ') && l.runes.any((r) => r >= 0x1F1E6 && r <= 0x1F1FF)) {
        // Looks like "FLAG Name", extract the name part
        return l.split(' ').sublist(1).join(' ');
      }
      return l;
    }).toSet();
  }

  Future<void> _saveLanguages() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isLoading = true);
    try {
      await _userService.updateLearningLanguages(
        widget.userId,
        _selectedLanguages.toList(),
      );
      if (mounted) {
        ShadToaster.of(context).show(
          ShadToast(
            description: Text(l10n.languagesUpdated),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.of(context).pop(); // Go back to profile on success
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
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
      appBar: AppBar(
        title: Text(l10n.selectLanguages),
        actions: [
          TextButton(
            onPressed: _isLoading ? null : _saveLanguages,
            child: _isLoading
                ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: AppTheme.accentColor,))
                : Text(l10n.save.toUpperCase()),
          )
        ],
      ),
      body: FutureBuilder(
        future: LanguageService().getSupportedLanguages(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return SizedBox(
                height: 5,   // controls the spinner size
                child: const LinearProgressIndicator(minHeight: 2, color: AppTheme.accentColor));
          }
          final languages = snapshot.data!;

          return ListView.builder(
            itemCount: languages.length,
            itemBuilder: (context, index) {
              final language = languages[index].name;
              final fullLanguageName = '${languages[index].flag} $language';
              final isSelected = _selectedLanguages.contains(language);

              return CheckboxListTile(
                title: Text(fullLanguageName),
                value: isSelected,
                onChanged: (bool? value) async {
                  if (value == true && _selectedLanguages.isNotEmpty && !widget.isPremium) {
                    showDialog(
                      context: context,
                      builder: (context) => ShadDialog(
                        removeBorderRadiusWhenTiny: false,
                        constraints: BoxConstraints(
                          maxWidth: MediaQuery.sizeOf(context).width * 0.8,
                          maxHeight: MediaQuery.sizeOf(context).height * 0.8,
                        ),
                        title: Text(l10n.upgradeToPremium),
                        description: Text(l10n.freeUserLanguageLimit),
                        actions: [
                          ShadButton(child: Text(l10n.cancel), onPressed: () => Navigator.of(context).pop()),
                          ShadButton(
                            gradient: const LinearGradient(colors: [
                              AppTheme.accentColor,
                              Colors.indigo,
                            ]),
                            child: Text(l10n.upgrade),
                            onPressed: () {
                              Navigator.of(context).pop();
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const PaywallScreen()));
                            },
                          ),
                        ],
                      ),
                    );
                    return;
                  }

                  if (value == true) {
                    // Warning if same as device language
                    final String deviceLang = Localizations.localeOf(context).languageCode;
                    final String? selectedCode = await LanguageService().getLanguageCode(language);
                    
                    if (selectedCode != null && selectedCode == deviceLang) {
                      if (context.mounted) {
                        final proceed = await showShadDialog<bool>(
                          context: context,
                          builder: (context) => ShadDialog.alert(
                            title: Text(l10n.knownLanguageWarningTitle),
                            description: Text(l10n.knownLanguageWarningEditDescription),
                            actions: [
                              ShadButton.outline(
                                child: Text(l10n.cancel),
                                onPressed: () => Navigator.of(context).pop(false),
                              ),
                              ShadButton(
                                child: Text(l10n.proceed),
                                onPressed: () => Navigator.of(context).pop(true),
                              ),
                            ],
                          ),
                        );
                        if (proceed != true) return;
                      }
                    }
                  }

                  setState(() {
                    if (value == true) {
                      _selectedLanguages.add(language);
                      ShadToaster.of(context).show(
                        ShadToast(
                          description: Text(l10n.languageAdded(language)),
                        ),
                      );
                    } else {
                      _selectedLanguages.remove(language);
                      ShadToaster.of(context).show(
                        ShadToast(
                          description: Text(l10n.languageRemoved(language)),
                        ),
                      );
                    }
                  });
                },
              );
            },
          );
        }
      ),
    );
  }
}