import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lingua_leap/models/language_model.dart';
import 'package:lingua_leap/services/language_service.dart';
import 'package:lingua_leap/providers/locale_provider.dart';
import 'package:provider/provider.dart';
import 'package:lingua_leap/services/location_service.dart';
import 'package:lingua_leap/features/auth/services/auth_service.dart';
import 'package:lingua_leap/features/auth/services/user_service.dart';
import 'package:lingua_leap/features/core/screens/settings_screen.dart';
import 'package:lingua_leap/models/user_model.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../../../app/theme/theme.dart';
import '../../../custom_widgets/loader_until.dart';
import '../../../l10n/app_localizations.dart';
import 'package:lingua_leap/features/core/widgets/animated_strength_bar.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../../../main.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final UserService _userService = UserService();
  final AuthService _authService = AuthService();
  final LanguageService _languageService = LanguageService();
  final String? currentUserUID = FirebaseAuth.instance.currentUser?.uid;
  final User? _currentUser = FirebaseAuth.instance.currentUser;
  late Future<UserModel?> userProfileFuture;
  late TextEditingController _aboutController;
  bool _isEditing = false;
  List<Language> _supportedLanguages = [];

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
    _loadLanguages();
    _aboutController = TextEditingController();
  }

  Future<void> _loadLanguages() async {
    try {
      final langs = await _languageService.getSupportedLanguages();
      if (langs.isNotEmpty && mounted) {
        setState(() {
          _supportedLanguages = langs;
        });
      }
    } catch (e) {
      debugPrint("Error loading languages in Profile: $e");
    }
  }

  @override
  void dispose() {
    _aboutController.dispose();
    super.dispose();
  }

  Future<UserModel?> _loadUserProfile() async {
    if (_currentUser != null) {
      userProfileFuture = _userService.getUserProfile(_currentUser.uid);
      return userProfileFuture;
    }
    return null;
  }

  void _saveAbout() {
    final l10n = AppLocalizations.of(context)!;
    final text = _aboutController.text.trim();
    if (text.length > 150) {
      ShadToaster.of(context).show(
        ShadToast(
          description: Text(l10n.bioLimitError),
          backgroundColor: Colors.redAccent.shade100,
        ),
      );
      return;
    }

    if (text.isNotEmpty) {
      _userService.updateUserAbout(_currentUser!.uid, text);
      ShadToaster.of(context).show(
        ShadToast(
          description: Text(l10n.bioUpdateSuccess),
          backgroundColor: Colors.greenAccent.shade100,
        ),
      );
      setState(() => _isEditing = false);
    }
  }

  Future<void> _pickAndUploadImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery, imageQuality: 75);

    if (image == null) return;

    final User? currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) return;

    setState(() {
      userProfileFuture = Future.value(null);
    });

    try {
      final File imageFile = File(image.path);
      final storageRef = FirebaseStorage.instance.ref().child('user_profile_pictures').child('${currentUser.uid}.jpg');

      final uploadTask = storageRef.putFile(imageFile);
      final TaskSnapshot snapshot = await uploadTask.whenComplete(() {});

      final String downloadUrl = await snapshot.ref.getDownloadURL();

      await _userService.updateUserProfilePicture(currentUser.uid, downloadUrl);

      if (mounted) {
        ShadToaster.of(context).show(
          ShadToast(
            description: Text(AppLocalizations.of(context)!.profilePictureUpdateSuccess),
            backgroundColor: Colors.greenAccent.shade100,
          ),
        );
      }
    } catch (e) {
      debugPrint("Error uploading profile picture: $e");
      if (mounted) {
        ShadToaster.of(context).show(
          ShadToast(description: Text(AppLocalizations.of(context)!.profilePictureUpdateError(e.toString()))),
        );
      }
    } finally {
      setState(() {
        _loadUserProfile();
      });
    }
  }

  Widget _buildCard({required Widget child}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ShadTheme.of(context).colorScheme.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: ShadTheme.of(context).colorScheme.border.withValues(alpha: 0.6),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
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
    final theme = ShadTheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final currentLocale = Provider.of<LocaleProvider>(context).locale;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.profileTitle, style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          if (_supportedLanguages.isNotEmpty)
            ShadSelect<Locale>(
              minWidth: 70,
              initialValue: currentLocale,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              options: _supportedLanguages.map((lang) => ShadOption(
                value: Locale(lang.code),
                child: Text('${lang.flag} ${lang.name}'),
              )).toList(),
              selectedOptionBuilder: (context, value) => Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(value.languageCode.toUpperCase(), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                ],
              ),
              onChanged: (Locale? newLocale) {
                if (newLocale != null) {
                  Provider.of<LocaleProvider>(context, listen: false).setLocale(newLocale);
                }
              },
            ),
          IconButton(
            icon: const Icon(LucideIcons.settings, size: 20),
            onPressed: () {
              userProfileFuture.then((user) {
                if (!context.mounted) return;
                if (user != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SettingsScreen(user: user)),
                  ).then((_) => setState(() {
                        _loadUserProfile();
                      }));
                }
              });
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadUserProfile,
        child: SingleChildScrollView(
          controller: ScrollController(),
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: FutureBuilder<UserModel?>(
                future: currentUserUID != null ? _userService.getUserProfile(currentUserUID!) : null,
                builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 40),
                    child: CircularProgressIndicator(strokeWidth: 2, color: AppTheme.accentColor),
                  ),
                );
              }
              if (!snapshot.hasData || snapshot.data == null) {
                return Center(child: Text(l10n.userNotFound));
              }

              final user = snapshot.data!;
              final bool isPremium = user.subscriptionStatus == 'premium';
              final currentLevel = (user.totalScore / 1000).floor();
              final progressInCurrentLevel = (user.totalScore % 1000) / 1000.0;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ===== Hero Profile Card =====
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 20),
                    padding: const EdgeInsets.all(20),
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
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Center(
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  if (user.profilePictureUrl != null) {
                                    showShadDialog(
                                      context: context,
                                      builder: (context) => ShadDialog(
                                        backgroundColor: Colors.transparent,
                                        padding: EdgeInsets.zero,
                                        child: InteractiveViewer(
                                          child: Image.network(user.profilePictureUrl!),
                                        ),
                                      ),
                                    );
                                  }
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(3),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(color: AppTheme.accentColor, width: 3),
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppTheme.accentColor.withValues(alpha: 0.2),
                                        blurRadius: 12,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: ShadAvatar(
                                    user.profilePictureUrl,
                                    size: const Size(90, 90),
                                    placeholder: Icon(LucideIcons.user, size: 44, color: theme.colorScheme.mutedForeground),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 2,
                                child: GestureDetector(
                                  onTap: _pickAndUploadImage,
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: AppTheme.accentColor,
                                      shape: BoxShape.circle,
                                      border: Border.all(color: theme.colorScheme.background, width: 3),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withValues(alpha: 0.15),
                                          blurRadius: 6,
                                        ),
                                      ],
                                    ),
                                    child: const Icon(LucideIcons.camera, size: 16, color: Colors.white),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          user.displayName.isNotEmpty ? user.displayName : user.email.split('@').first,
                          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 20),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          user.email,
                          style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: isPremium ? Colors.amber.withValues(alpha: 0.2) : Colors.grey.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: isPremium ? Colors.amber : Colors.grey.shade400,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    isPremium ? LucideIcons.crown : LucideIcons.sparkles,
                                    size: 12,
                                    color: isPremium ? Colors.amber.shade800 : Colors.grey.shade700,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    isPremium ? "PREMIUM" : "FREE PLAN",
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w900,
                                      color: isPremium ? Colors.amber.shade900 : Colors.grey.shade700,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.amber.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(LucideIcons.trophy, size: 12, color: Colors.amber.shade800),
                                  const SizedBox(width: 4),
                                  Text(
                                    "LEVEL $currentLevel",
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w900,
                                      color: Colors.amber.shade900,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (user.languageStrength != null)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: AppTheme.accentColor.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(LucideIcons.zap, size: 12, color: AppTheme.accentColor),
                                    const SizedBox(width: 4),
                                    Text(
                                      user.languageStrength!.name.toUpperCase(),
                                      style: const TextStyle(
                                        fontSize: 10,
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

                  // ===== Bio Section =====
                  _buildCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildSectionHeader(
                              title: l10n.bio.toUpperCase(),
                              icon: LucideIcons.userCheck,
                              color: AppTheme.accentColor,
                            ),
                            ShadButton.ghost(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              onPressed: () {
                                if (_isEditing) {
                                  _saveAbout();
                                } else {
                                  setState(() => _isEditing = true);
                                }
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(_isEditing ? LucideIcons.check : LucideIcons.pencil, size: 14, color: AppTheme.accentColor),
                                  const SizedBox(width: 4),
                                  Text(
                                    _isEditing ? l10n.saveBio : l10n.editBio,
                                    style: const TextStyle(color: AppTheme.accentColor, fontWeight: FontWeight.bold, fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        if (_isEditing)
                          ShadInput(
                            controller: _aboutController..text = user.about ?? '',
                            maxLines: 3,
                            placeholder: Text(l10n.bioPlaceholder),
                          )
                        else
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: ShadTheme.of(context).colorScheme.muted.withValues(alpha: 0.4),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              user.about?.isNotEmpty == true ? user.about! : l10n.bioPlaceholder,
                              style: TextStyle(
                                fontSize: 13,
                                fontStyle: user.about == null ? FontStyle.italic : null,
                                color: user.about == null ? theme.colorScheme.mutedForeground : null,
                                height: 1.4,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),

                  // ===== Location Section =====
                  _buildCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSectionHeader(
                          title: l10n.location.toUpperCase(),
                          icon: LucideIcons.mapPin,
                          color: Colors.redAccent,
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.red.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(LucideIcons.mapPin, color: Colors.red, size: 20),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    user.location ?? l10n.noLocationSet,
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                  ),
                                  if (user.location == null)
                                    Text(
                                      l10n.locationMatchmakingPrompt,
                                      style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                                    ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            ShadIconButton.ghost(
                              height: 36,
                              width: 36,
                              icon: const Icon(LucideIcons.refreshCw, size: 16, color: AppTheme.accentColor),
                              onPressed: () async {
                                final locationService = LocationService();
                                final country = await locationService.getCurrentCountry();
                                if (country != null) {
                                  await _userService.updateUserLocation(user.uid, country);
                                  if (!context.mounted) return;
                                  setState(() {
                                    _loadUserProfile();
                                  });
                                  ShadToaster.of(context).show(ShadToast(
                                    description: Text(l10n.locationUpdateSuccess(country)),
                                    backgroundColor: Colors.greenAccent.shade100,
                                  ));
                                } else {
                                  if (!context.mounted) return;
                                  ShadToaster.of(context).show(ShadToast(
                                    description: Text(l10n.locationGpsError),
                                    backgroundColor: Colors.orangeAccent,
                                  ));
                                }
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // ===== Stats Cards =====
                  Row(
                    children: [
                      Expanded(
                        child: _buildCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Colors.amber.withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Icon(LucideIcons.trophy, size: 16, color: Colors.amber.shade700),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    "Level $currentLevel",
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              AnimatedStrengthBar(progress: progressInCurrentLevel),
                              const SizedBox(height: 6),
                              Text(
                                l10n.progressTowardsNextLevel((progressInCurrentLevel * 100).toInt()),
                                style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: AppTheme.accentColor.withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Icon(LucideIcons.zap, size: 16, color: AppTheme.accentColor),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    l10n.strength,
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                user.languageStrength?.name.toUpperCase() ?? 'BEGINNER',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 15,
                                  color: AppTheme.accentColor,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "${user.totalScore} Total PTS",
                                style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  // ===== Learning Languages =====
                  _buildCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSectionHeader(
                          title: l10n.learning.toUpperCase(),
                          icon: LucideIcons.languages,
                          color: Colors.blue,
                        ),
                        const SizedBox(height: 12),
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
                                    l10n.noLanguagesSelected,
                                    style: TextStyle(fontSize: 12, color: Colors.grey.shade500, fontStyle: FontStyle.italic),
                                  ),
                                ],
                        ),
                      ],
                    ),
                  ),

                  // ===== Sign Out Button =====
                  Container(
                    margin: const EdgeInsets.only(top: 8, bottom: 24),
                    child: ShadButton.destructive(
                      width: double.infinity,
                      size: ShadButtonSize.lg,
                      onPressed: () async {
                        await showLoaderUntil(
                          context,
                          _authService.signOut(),
                          message: l10n.signingOut,
                        );
                        if (navigatorKey.currentState != null) {
                          navigatorKey.currentState!.popUntil((route) => route.isFirst);
                        } else if (context.mounted) {
                          Navigator.of(context).popUntil((route) => route.isFirst);
                        }
                      },
                      leading: const Icon(LucideIcons.logOut, size: 16),
                      child: Text(l10n.signOut, style: const TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    ),
  ),
);
}
}
