import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lingua_leap/app/theme/theme.dart';
import 'package:lingua_leap/features/auth/services/auth_service.dart';
import 'package:lingua_leap/features/auth/services/user_service.dart';
import 'package:lingua_leap/models/language_strength.dart';
import 'package:lingua_leap/models/user_model.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../../../custom_widgets/loader_until.dart';
import '../../../l10n/app_localizations.dart';
import '../../../main.dart';
import '../../../providers/theme_provider.dart';
import '../../monetization/screens/paywall_screen.dart';
import 'edit_languages_screen.dart';
import 'package:lingua_leap/services/location_service.dart';

class SettingsScreen extends StatefulWidget {
  final UserModel user;
  const SettingsScreen({super.key, required this.user});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final UserService _userService = UserService();
  final AuthService _authService = AuthService();
  final String? currentUserUID = FirebaseAuth.instance.currentUser?.uid;
  final User? _currentUser = FirebaseAuth.instance.currentUser;
  late Future<UserModel?>? userProfileFuture;
  late bool _isDailyReminderEnabled;
  late bool _isLocationEnabled;

  @override
  void initState() {
    super.initState();
    _isDailyReminderEnabled = widget.user.isDailyReminderEnabled;
    _isLocationEnabled = widget.user.isLocationEnabled;
    _loadUserProfile();
  }

  Future<UserModel?> _loadUserProfile() async {
    if (_currentUser != null) {
      userProfileFuture = _userService.getUserProfile(_currentUser.uid);
      return userProfileFuture;
    }
    return null;
  }

  void _showLanguageStrengthDialog(UserModel user) {
    final bool isPremium = user.subscriptionStatus == 'premium';
    final l10n = AppLocalizations.of(context)!;

    showShadDialog(
      context: context,
      builder: (cxt) => ShadDialog(
        padding: const EdgeInsets.all(24),
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.88),
        removeBorderRadiusWhenTiny: false,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.accentColor.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(LucideIcons.zap, color: AppTheme.accentColor, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                l10n.selectLanguageLevel,
                style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
              ),
            ),
          ],
        ),
        description: !isPremium ? Text(l10n.levelLockedUpgradePrompt, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)) : null,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            children: LanguageStrength.values.map((strength) {
              final bool isDisabled = !isPremium && strength != LanguageStrength.beginner;
              final bool isSelected = user.languageStrength == strength;

              return GestureDetector(
                onTap: isDisabled ? () {
                  Navigator.of(context).pop();
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const PaywallScreen()));
                } : () async {
                  await _userService.updateUserLanguageStrength(user.uid, strength);
                  if (!mounted) return;
                  setState(() { userProfileFuture = _loadUserProfile(); });
                  ShadToaster.of(context).show(ShadToast(description: Text(l10n.languageLevelUpdated(strength.name.toUpperCase()))));
                  Navigator.of(context).pop();
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isDisabled 
                        ? Colors.grey.withValues(alpha: 0.08) 
                        : (isSelected ? AppTheme.accentColor.withValues(alpha: 0.1) : ShadTheme.of(context).colorScheme.card),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected 
                          ? AppTheme.accentColor 
                          : ShadTheme.of(context).colorScheme.border.withValues(alpha: 0.6),
                      width: isSelected ? 1.5 : 1.0,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isDisabled 
                              ? Colors.grey.withValues(alpha: 0.1) 
                              : (isSelected ? AppTheme.accentColor : Colors.grey.withValues(alpha: 0.12)),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          strength == LanguageStrength.beginner 
                              ? LucideIcons.sprout 
                              : (strength == LanguageStrength.intermediate ? LucideIcons.flame : LucideIcons.trophy),
                          color: isDisabled ? Colors.grey : (isSelected ? Colors.white : AppTheme.accentColor),
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          strength.name[0].toUpperCase() + strength.name.substring(1),
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                            color: isDisabled ? Colors.grey : null,
                          ),
                        ),
                      ),
                      if (isDisabled)
                        const Icon(LucideIcons.lock, size: 16, color: Colors.grey)
                      else if (isSelected)
                        const Icon(LucideIcons.checkCircle2, size: 18, color: AppTheme.accentColor),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  void _showDeactivationDialog() {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (cxt) => ShadDialog(
        removeBorderRadiusWhenTiny: false,
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.9),
        title: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(LucideIcons.alertTriangle, color: Colors.red, size: 32),
            ),
            const SizedBox(height: 12),
            Text(
              l10n.deactivateAccount,
              style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        description: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.red.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.red.withValues(alpha: 0.2)),
            ),
            child: Text(
              l10n.deactivateAccountConfirm,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade700, height: 1.4),
            ),
          ),
        ),
        actions: [
          ShadButton.outline(
            child: Text(l10n.cancel),
            onPressed: () => Navigator.of(context).pop(),
          ),
          ShadButton.destructive(
            child: Text(l10n.deactivate),
            onPressed: () async {
              if (!mounted) return;
              try {
                await showLoaderUntil(
                  context,
                  Future(() async {
                    final callable = FirebaseFunctions.instance.httpsCallable('deactivateUserAccount');
                    await callable.call();
                    await _authService.signOut();
                  }),
                  message: l10n.deactivatingAccount,
                );
                if (navigatorKey.currentState != null) {
                  navigatorKey.currentState!.popUntil((route) => route.isFirst);
                } else if (mounted) {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                }
              } catch (e) {
                if (!mounted) return;
                ShadToaster.of(context).show(
                  ShadToast(description: Text(l10n.deactivateAccountError(e.toString()))),
                );
              }
            },
          ),
        ],
      ),
    );
  }

  void _navigateToEditLanguages(UserModel user) async {
    final bool isPremium = user.subscriptionStatus == 'premium';
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditLanguagesScreen(
          userId: user.uid,
          initialLanguages: user.learningLanguages,
          isPremium: isPremium,
        ),
      ),
    ).then((_) {
      if (mounted) {
        setState(() {
          userProfileFuture = _loadUserProfile();
        });
      }
    });
  }

  Widget _buildSectionCard({required Widget child}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Material(
        color: ShadTheme.of(context).colorScheme.card,
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: ShadTheme.of(context).colorScheme.border.withValues(alpha: 0.6),
            ),
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _buildSectionHeader({required String title, required IconData icon, required Color color}) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 18),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 12.5,
            color: color,
            letterSpacing: 0.8,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final ScrollController scrollController = ScrollController();
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settingsTitle, style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: FutureBuilder<UserModel?>(
        future: userProfileFuture,
        initialData: widget.user,
        builder: (context, snapshot) {
          final user = snapshot.data ?? widget.user;
          final bool isPremium = user.subscriptionStatus == 'premium';

          return RefreshIndicator(
            onRefresh: () async {
              setState(() {
                userProfileFuture = _userService.getUserProfile(_currentUser!.uid);
              });
              await userProfileFuture;
            },
            child: Scrollbar(
              controller: scrollController,
              child: SingleChildScrollView(
                controller: scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16.0),
                child: Align(
                  alignment: Alignment.topCenter,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 600),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                    // ===== Profile Header Card =====
                    Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppTheme.accentColor.withValues(alpha: 0.15),
                            AppTheme.accentColor2.withValues(alpha: 0.08),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: AppTheme.accentColor.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: AppTheme.accentColor, width: 2),
                            ),
                            child: ShadAvatar(
                              user.profilePictureUrl,
                              size: const Size(56, 56),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  user.displayName.isNotEmpty ? user.displayName : user.email.split('@').first,
                                  style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  user.email,
                                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 4,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: isPremium ? Colors.amber.withValues(alpha: 0.2) : Colors.grey.withValues(alpha: 0.15),
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: isPremium ? Colors.amber : Colors.grey.shade400,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            isPremium ? LucideIcons.crown : LucideIcons.sparkles,
                                            size: 11,
                                            color: isPremium ? Colors.amber.shade800 : Colors.grey.shade700,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            isPremium ? "PREMIUM" : "FREE PLAN",
                                            style: TextStyle(
                                              fontSize: 9.5,
                                              fontWeight: FontWeight.w900,
                                              color: isPremium ? Colors.amber.shade900 : Colors.grey.shade700,
                                              letterSpacing: 0.5,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (user.languageStrength != null)
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                        decoration: BoxDecoration(
                                          color: AppTheme.accentColor.withValues(alpha: 0.15),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(LucideIcons.zap, size: 11, color: AppTheme.accentColor),
                                            const SizedBox(width: 4),
                                            Text(
                                              user.languageStrength!.name.toUpperCase(),
                                              style: const TextStyle(
                                                fontSize: 9.5,
                                                fontWeight: FontWeight.w900,
                                                color: AppTheme.accentColor,
                                                letterSpacing: 0.5,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // ===== Section 1: Preferences =====
                    _buildSectionCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildSectionHeader(
                            title: "PREFERENCES & EXPERIENCE",
                            icon: LucideIcons.sliders,
                            color: AppTheme.accentColor,
                          ),
                          const SizedBox(height: 12),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.amber.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                themeNotifier.value == ThemeMode.dark ? LucideIcons.moon : LucideIcons.sun,
                                color: Colors.amber.shade700,
                                size: 18,
                              ),
                            ),
                            title: Text(l10n.themeMode, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            subtitle: Text(
                              themeNotifier.value == ThemeMode.light ? l10n.lightTheme : l10n.darkTheme,
                              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                            ),
                            trailing: ValueListenableBuilder<ThemeMode>(
                              valueListenable: themeNotifier,
                              builder: (context, mode, _) {
                                return ShadIconButton.ghost(
                                  height: 36,
                                  width: 36,
                                  icon: Icon(
                                    mode == ThemeMode.dark ? LucideIcons.moon : LucideIcons.sun,
                                    size: 18,
                                    color: Colors.amber.shade700,
                                  ),
                                  onPressed: () {
                                    themeNotifier.value = mode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
                                  },
                                );
                              },
                            ),
                            onTap: () {
                              final mode = themeNotifier.value;
                              themeNotifier.value = mode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
                            },
                          ),
                          const Divider(height: 16),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.purple.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(LucideIcons.signal, color: Colors.purple, size: 18),
                            ),
                            title: Text(l10n.languageLevel, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            subtitle: Text(
                              user.languageStrength?.name.toUpperCase() ?? l10n.notSet,
                              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                            ),
                            trailing: const Icon(LucideIcons.chevronRight, size: 18, color: Colors.grey),
                            onTap: () => _showLanguageStrengthDialog(user),
                          ),
                        ],
                      ),
                    ),

                    // ===== Section 2: Learning Languages =====
                    _buildSectionCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildSectionHeader(
                            title: "LEARNING LANGUAGES",
                            icon: LucideIcons.languages,
                            color: Colors.blue,
                          ),
                          const SizedBox(height: 12),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(l10n.editLearningLanguages, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            subtitle: Text(
                              user.learningLanguages.isNotEmpty 
                                  ? "${user.learningLanguages.length} active language(s)"
                                  : l10n.noLanguagesSelectedYet,
                              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                            ),
                            trailing: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.blue.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(LucideIcons.pencil, size: 12, color: Colors.blue),
                                  SizedBox(width: 4),
                                  Text("Edit", style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.blue)),
                                ],
                              ),
                            ),
                            onTap: () async {
                              _navigateToEditLanguages(user);
                            },
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8.0,
                            runSpacing: 8.0,
                            children: user.learningLanguages.isNotEmpty
                                ? user.learningLanguages.map((lang) {
                                    return Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: AppTheme.accentColor.withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(color: AppTheme.accentColor.withValues(alpha: 0.3)),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(LucideIcons.globe, size: 14, color: AppTheme.accentColor),
                                          const SizedBox(width: 6),
                                          Text(
                                            lang,
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                              color: AppTheme.accentColor,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }).toList()
                                : [
                                    Text(
                                      l10n.noLanguagesSelectedYet,
                                      style: TextStyle(fontSize: 12, color: Colors.grey.shade500, fontStyle: FontStyle.italic),
                                    ),
                                  ],
                          ),
                        ],
                      ),
                    ),

                    // ===== Section 3: Notifications & Discovery =====
                    _buildSectionCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildSectionHeader(
                            title: "NOTIFICATIONS & DISCOVERY",
                            icon: LucideIcons.bellRing,
                            color: Colors.green,
                          ),
                          const SizedBox(height: 12),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.green.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(LucideIcons.bell, color: Colors.green, size: 18),
                            ),
                            title: Text(l10n.dailyReminders, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            subtitle: Text(l10n.dailyRemindersSubtitle, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                            trailing: ShadSwitch(
                              value: _isDailyReminderEnabled,
                              onChanged: (bool value) async {
                                setState(() {
                                  _isDailyReminderEnabled = value;
                                });
                                await _userService.updateDailyReminderPreference(user.uid, value);
                                if (!context.mounted) return;
                                ShadToaster.of(context).show(ShadToast(
                                  description: Text(value ? l10n.dailyRemindersEnabled : l10n.dailyRemindersDisabled),
                                ));
                              },
                            ),
                          ),
                          const Divider(height: 16),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.teal.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(LucideIcons.mapPin, color: Colors.teal, size: 18),
                            ),
                            title: Text(l10n.locationDiscoverability, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            subtitle: Text(l10n.locationDiscoverabilitySubtitle, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                            trailing: ShadSwitch(
                              value: _isLocationEnabled,
                              onChanged: (bool value) async {
                                setState(() {
                                  _isLocationEnabled = value;
                                });
                                
                                await _userService.updateLocationPreference(user.uid, value);
                                
                                if (value) {
                                  final locationService = LocationService();
                                  final country = await locationService.getCurrentCountry();
                                  if (country != null) {
                                    await _userService.updateUserLocation(user.uid, country);
                                  }
                                }

                                if (!context.mounted) return;
                                ShadToaster.of(context).show(ShadToast(
                                  description: Text(value ? l10n.locationDiscoverabilityEnabled : l10n.locationDiscoverabilityDisabled),
                                ));
                              },
                            ),
                          ),
                        ],
                      ),
                    ),

                    // ===== Section 4: Account Actions =====
                    Container(
                      margin: const EdgeInsets.only(top: 8, bottom: 24),
                      child: Material(
                        color: Colors.red.withValues(alpha: 0.04),
                        borderRadius: BorderRadius.circular(20),
                        clipBehavior: Clip.antiAlias,
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.red.withValues(alpha: 0.2)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSectionHeader(
                                title: "ACCOUNT ACTIONS",
                                icon: LucideIcons.shieldAlert,
                                color: Colors.redAccent,
                              ),
                              const SizedBox(height: 12),
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.red.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(LucideIcons.userX, color: Colors.red, size: 18),
                                ),
                                title: Text(l10n.deactivateAccount, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.red)),
                                subtitle: Text("Permanently deactivate your profile and data", style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                                trailing: const Icon(LucideIcons.chevronRight, size: 18, color: Colors.red),
                                onTap: _showDeactivationDialog,
                              ),
                            ],
                          ),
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
    },
  ),
);
}
}
