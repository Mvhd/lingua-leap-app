import 'package:flutter/material.dart';
import 'package:lingua_leap/models/user_model.dart';
import 'package:lingua_leap/features/auth/services/user_service.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../../../l10n/app_localizations.dart';

class UserProfileScreen extends StatefulWidget {
  final String userId;

  const UserProfileScreen({super.key, required this.userId});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  final UserService _userService = UserService();
  Future<UserModel?>? _userProfileFuture;

  @override
  void initState() {
    super.initState();
    _userProfileFuture = _userService.getUserProfile(widget.userId);
  }

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.userProfileTitle),
        centerTitle: true,
      ),
      body: FutureBuilder<UserModel?>(
        future: _userProfileFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || !snapshot.hasData || snapshot.data == null) {
            return Center(child: Text(l10n.userNotFound));
          }

          final user = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: ShadCard(
                  title: Column(
                    children: [
                      Center(
                        child: ShadAvatar(
                          user.profilePictureUrl,
                          placeholder: const Icon(Icons.person), // ShadAvatar handles placeholder text if image fails
                          size: Size(200,200),
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(user.displayName, style: theme.textTheme.h4),
                    ],
                  ),
                  description: Center(
                    child: Text(
                      user.email,
                      style: theme.textTheme.muted,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (user.isLocationEnabled && user.location != null) ...[
                          Row(
                            children: [
                              const Icon(LucideIcons.mapPin, size: 16, color: Colors.red),
                              const SizedBox(width: 8),
                              Text(user.location!, style: theme.textTheme.p.copyWith(fontWeight: FontWeight.w600)),
                            ],
                          ),
                          const SizedBox(height: 16),
                        ],
                        Text(l10n.about, style: const TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text(
                          user.about != null && user.about!.isNotEmpty
                              ? user.about!
                              : l10n.noBioYet,
                          style: const TextStyle(fontStyle: FontStyle.italic),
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
