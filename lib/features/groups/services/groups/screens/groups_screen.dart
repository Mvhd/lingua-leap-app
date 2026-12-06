import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lingua_leap/features/groups/services/group_service.dart';
import 'package:lingua_leap/models/group_model.dart';
import 'package:lingua_leap/features/chat/screens/classroom_screen.dart';
import 'package:lingua_leap/l10n/app_localizations.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:lingua_leap/features/auth/services/user_service.dart';
import 'package:lingua_leap/features/core/widgets/animated_strength_bar.dart';
import 'package:lingua_leap/models/user_model.dart';
import '../../../../../app/theme/theme.dart';
import 'package:lingua_leap/models/language_model.dart';
import 'package:lingua_leap/services/language_service.dart';
import '../../../../core/screens/settings_screen.dart';
import '../../../../monetization/screens/paywall_screen.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class GroupsScreen extends StatefulWidget {
  const GroupsScreen({super.key});

  @override
  State<GroupsScreen> createState() => _GroupsScreenState();
}

class _GroupsScreenState extends State<GroupsScreen> {
  final GroupService _groupService = GroupService();
  final UserService _userService = UserService();
  UserModel? _currentUser;
  final _groupNameController = TextEditingController();
  final _groupMottoController = TextEditingController();
  final _groupCodeController = TextEditingController();
  String? _selectedLanguage;
  late Future<List<String>> _languageNamesFuture;

  @override
  void initState() {
    super.initState();
    _languageNamesFuture = _groupService.getLanguageNames();
    _loadCurrentUser();
  }

  void _loadCurrentUser() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      final user = await _userService.getUserProfile(uid);
      if (mounted) {
        setState(() {
          _currentUser = user;
        });
      }
    }
  }

  void _showNoLearningLanguageWarning(BuildContext context, UserModel user) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => ShadDialog.alert(
        removeBorderRadiusWhenTiny: false,
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.9),
        title: Text(l10n.noLearningLanguageTitle),
        description: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(l10n.noLearningLanguageMessage),
        ),
        actions: [
          ShadButton.outline(
            child: Text(l10n.cancel),
            onPressed: () => Navigator.of(context).pop(),
          ),
          ShadButton(
            child: Text(l10n.goToSettings),
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => SettingsScreen(user: user)),
              ).then((_) => _loadCurrentUser());
            },
          ),
        ],
      ),
    );
  }

  //Dialog for creating a group
  void _showCreateGroupDialog(int currentGroupCount) async {
    final supportedLanguages = await _languageNamesFuture;
    if(!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    
    // Check premium status
    final uid = FirebaseAuth.instance.currentUser?.uid;
    bool isPremium = false;
    if (uid != null) {
      final user = await _userService.getUserProfile(uid);
      isPremium = user?.subscriptionStatus == 'premium';
    }

    if (currentGroupCount >= 1 && !isPremium) {
      // User is on the free plan and has reached their limit
      if (mounted) {
        showDialog(
          context: context,
          builder: (context) => ShadDialog(
            removeBorderRadiusWhenTiny: false,
            constraints: BoxConstraints(
              maxWidth: MediaQuery.sizeOf(context).width * 0.8,
              maxHeight: MediaQuery.sizeOf(context).height * 0.8,
            ),
            title: Text(l10n.upgradeToPremium),
            description: Text(l10n.freeUserGroupLimit),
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
      }
      return; // Stop the function here
    }
    _groupNameController.clear();
    _groupMottoController.clear();
    _selectedLanguage = null; // Reset the selected language

    if (!mounted) return;
    showDialog(
      context: context,
      builder: (dialogContext) {
        // Use a StatefulBuilder to allow the dialog's state to be updated
        return StatefulBuilder(
          builder: (cxt, setDialogState) {
            return ShadDialog(
              removeBorderRadiusWhenTiny: false,
              constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.8),
              title: Text(l10n.createGroup),
              actions: [
                ShadButton.ghost(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l10n.cancel),
                ),
                ShadButton(
                  onPressed: () async {
                    final groupName = _groupNameController.text.trim();
                    final groupMotto = _groupMottoController.text.trim();
                    String? validationError;
                    
                    final groupNameLower = groupName.toLowerCase();
                    if (groupMotto.length > 25) {
                      validationError = l10n.groupMottoLimitError;
                    } else if (!groupNameLower.endsWith(" group")) {
                      validationError = l10n.groupNameSuffixError;
                    } else {
                      bool startsWithAnyLanguage = false;
                      for (final lang in supportedLanguages) {
                        if (groupNameLower.startsWith("${lang.toLowerCase()} ")) {
                          startsWithAnyLanguage = true;
                          break;
                        }
                      }
                      
                      if (!startsWithAnyLanguage) {
                        validationError = l10n.groupNamePrefixError;
                      } else if (_selectedLanguage != null && !groupNameLower.startsWith("${_selectedLanguage!.toLowerCase()} ")) {
                        validationError = l10n.languageMismatchError;
                      }
                    }

                    if (validationError != null) {
                      if (mounted) {
                        ShadToaster.of(context).show(
                          ShadToast(
                            description: Text(validationError),
                            backgroundColor: Colors.redAccent.shade100,
                          ),
                        );
                      }
                      return;
                    }

                    //Check if a language was selected
                    if (_selectedLanguage == null) {
                      if (mounted) {
                        ShadToaster.of(context).show(
                           ShadToast(
                             description: Text(l10n.pleaseSelectLanguage),
                             backgroundColor: Colors.redAccent.shade100,
                          ),

                        );
                      }
                      return;
                    }

                    try {
                      //Use the selected language from the dropdown
                      await _groupService.createGroup(
                        groupName,
                        _selectedLanguage!,
                        groupMotto: groupMotto,
                      );

                      if (!mounted) return;
                      Navigator.of(context).pop();
                      ShadToaster.of(context).show(
                         ShadToast(
                           description: Text(l10n.groupCreateSuccess),
                           backgroundColor: Colors.green.shade300,
                        ),
                      );
                    } catch (e) {
                      if (mounted) {
                        ShadToaster.of(context).show(
                          ShadToast(
                            description: Text(e.toString().replaceFirst('Exception: ', ''),),
                            backgroundColor: Colors.redAccent.shade100,
                          ),
                        );
                      }
                    }
                  },
                  child: Text(l10n.join), // Should probably be 'Create' but following user request
                ),
              ],
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ShadInput(
                    controller: _groupNameController,
                    placeholder: Text(l10n.groupNamePlaceholder),
                    keyboardType: TextInputType.text,
                    decoration: const ShadDecoration(
                      hasError: true
                    ),
                  ),
                  const SizedBox(height: 12),
                  ShadInput(
                    controller: _groupMottoController,
                    placeholder: Text(l10n.groupMottoPlaceholder),
                    maxLength: 25,
                    keyboardType: TextInputType.text,
                  ),
                  const SizedBox(height: 12),

                  FutureBuilder<List<Language>>(
                    future: LanguageService().getSupportedLanguages(),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return const SizedBox(
                            height: 5,   // controls the spinner size
                            child: LinearProgressIndicator(minHeight: 2, color: AppTheme.accentColor));
                      }
                      final languages = snapshot.data!;
                      return ShadSelect<String>(
                        placeholder: Text(l10n.selectLanguagePlaceholder),
                        options: languages
                            .map((lang) => ShadOption(value: lang.name, child: Text('${lang.flag} ${lang.name}')))
                            .toList(),
                        selectedOptionBuilder: _selectedLanguage == null
                            ? null : (context, value) => ShadOption(value: _selectedLanguage!, child: Text(_selectedLanguage!)),
                        onChanged: (value) {
                          setDialogState(() => _selectedLanguage = value);
                        },
                      );
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  //Dialog for joining a group
  void _showJoinGroupDialog() {
    _groupCodeController.clear();
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (buildContext) {
        return ShadDialog(
          removeBorderRadiusWhenTiny: false,
          constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.8),
          title: Text(l10n.joinGroup),
          actions: [
            ShadButton.ghost(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.cancel),
            ),
            ShadButton(
              onPressed: () async {
                try {
                  await _groupService.joinGroupWithCode(_groupCodeController.text);
                  // Perform all context-dependent operations AFTER the await, guarded by 'mounted'
                  if (!mounted) return; // Early exit if not mounted

                  Navigator.of(context).pop();
                  ShadToaster.of(context).show(
                    ShadToast(title: Text(l10n.joinGroupSuccess)),
                  );
                } catch (e) {
                  if (!mounted) return;
                  ShadToaster.of(context).show(
                    ShadToast(title: Text(e.toString().replaceFirst('Exception: ', ''))),
                  );
                }
              },
              child: Text(l10n.join),
            ),
          ],
          child: ShadInput(
            controller: _groupCodeController,
            placeholder: Text(l10n.enterGroupCode),
            textCapitalization: TextCapitalization.characters,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // Wrap the entire screen in the StreamBuilder
    return StreamBuilder<List<GroupModel>>(
      stream: _groupService.getUserGroups(),
      builder: (context, snapshot) {
        // Handle loading state by showing a placeholder Scaffold
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            appBar: AppBar(title: Text(l10n.myGroups)),
            body: const Center(
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppTheme.accentColor,
              ),
            ),
          );
        }
        // Handle error state
        if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(title: Text(l10n.myGroups)),
            body: Center(child: SelectableText('Error: ${snapshot.error}')),
          );
        }

        // If we have data, define 'groups'. It's now accessible to the whole Scaffold.
        final groups = snapshot.data ?? [];

        // Return your full Scaffold now that 'groups' is available
        return Scaffold(
          appBar: AppBar(
            title: Text(l10n.myGroups),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ShadIconButton(
                  height: 30,
                  width: 30,
                  icon: const Icon(Icons.group_add_outlined, size: 18),
                  onPressed: _showJoinGroupDialog,
                ),
              ),
            ],
          ),
          body: Column(
            children: [
              _buildPendingInvitationsSection(),
              Expanded(
                child: groups.isEmpty
                    ? Center(
                  child: Text(
                    l10n.noGroupsJoined,
                    textAlign: TextAlign.center,
                  ),
                )
                    : AnimationLimiter(
                      child: ListView.builder(
                                  itemCount: groups.length,
                                  itemBuilder: (context, index) {
                      final group = groups[index];
                      return AnimationConfiguration.staggeredList(
                          position: index,
                          duration: const Duration(milliseconds: 375),
                          child: SlideAnimation(
                          verticalOffset: 50.0,
                          child: FadeInAnimation(
                              child: _buildGroupCard(group)
                          )
                          )
                      );
                      },
                      ),
                ),
              ),
            ],
          ),
          floatingActionButton: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              gradient: const LinearGradient(
                colors: [AppTheme.primaryColor, Colors.indigo],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.accentColor.withValues(alpha: 0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: FloatingActionButton.extended(
              heroTag: 'groups-fab',
              backgroundColor: Colors.transparent,
              elevation: 0,
              onPressed: () {
                _showCreateGroupDialog(groups.length);
              },
              icon: const Icon(LucideIcons.plus, color: Colors.white),
              label: Text(
                l10n.newGroup,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
  Widget _buildPendingInvitationsSection() {
    return StreamBuilder<List<GroupModel>>(
      stream: _groupService.getPendingInvitations(),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const SizedBox.shrink();
        }

        final invitations = snapshot.data!;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Text(
                AppLocalizations.of(context)!.pendingInvitations(invitations.length),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.accentColor,
                ),
              ),
            ),
            SizedBox(
              height: 140,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                itemCount: invitations.length,
                itemBuilder: (context, index) {
                  return _buildPendingInvitationCard(invitations[index]);
                },
              ),
            ),
            const Divider(),
          ],
        );
      },
    );
  }

  Widget _buildPendingInvitationCard(GroupModel group) {
    return Container(
      width: 250,
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                group.groupName,
                style: const TextStyle(fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                AppLocalizations.of(context)!.languageLabelWithParam(group.currentLanguage),
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ShadButton.ghost(
                    height: 30,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    onPressed: () => _groupService.declineInvitation(group.groupId),
                    child: Text(AppLocalizations.of(context)!.decline, style: const TextStyle(color: Colors.red)),
                  ),
                  const SizedBox(width: 8),
                  ShadButton(
                    height: 30,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    onPressed: () async {
                      try {
                        await _groupService.acceptInvitation(group.groupId);
                        if (!mounted) return;
                        ShadToaster.of(context).show(
                          ShadToast(description: Text(AppLocalizations.of(context)!.joinedGroupSuccess)),
                        );
                      } catch (e) {
                        if (!mounted) return;
                        ShadToaster.of(context).show(
                          ShadToast(
                            description: Text(e.toString().replaceFirst('Exception: ', '')),
                            backgroundColor: Colors.redAccent.shade100,
                          ),
                        );
                      }
                    },
                    child: Text(AppLocalizations.of(context)!.accept),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Dialog to invite a user by username
  void _showInviteUserDialog(GroupModel group) {
    final searchController = TextEditingController();
    final UserService userService = UserService();
    // Use a ValueNotifier to manage search query with a small delay if needed, 
    // or just rely on setDialogState for immediate reactivity as requested.
    
    showDialog(
      context: context,
      builder: (context0) {
        final l10n = AppLocalizations.of(context)!;
        return StatefulBuilder(
          builder: (context1, setDialogState) {
            return ShadDialog(
              removeBorderRadiusWhenTiny: false,
              constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.9),
              title: Text(l10n.inviteToGroup(group.groupName)),
              child: Material(
                color: Colors.transparent,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ShadInput(
                      controller: searchController,
                      placeholder: Text(l10n.searchByPlaceholder),
                      onChanged: (value) {
                        // Re-trigger the FutureBuilder inside the dialog
                        setDialogState(() {});
                      },
                      leading: const Icon(Icons.search, size: 18),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 250, // Slightly taller for better UX
                      child: FutureBuilder<List<UserModel>>(
                        future: userService.searchUsers(searchController.text),
                        builder: (context2, snapshot) {
                          if (searchController.text.trim().isEmpty) {
                            return Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.person_search, size: 40, color: Colors.grey),
                                  const SizedBox(height: 8),
                                  Text(l10n.typeToFindUsers, style: const TextStyle(color: Colors.grey)),
                                ],
                              ),
                            );
                          }
                          if (snapshot.connectionState == ConnectionState.waiting) {
                            return const Center(child: CircularProgressIndicator(strokeWidth: 2));
                          }
                          final users = snapshot.data ?? [];
                          if (users.isEmpty) {
                            return Center(child: Text(l10n.noUsersMatched));
                          }
                          return ListView.builder(
                            itemCount: users.length,
                            itemBuilder: (context3, index) {
                              final user = users[index];
                              // Don't show users who are already members or invited
                              final bool isMember = group.members.contains(user.uid);
                              final bool isInvited = group.pendingInvites.contains(user.uid);
                              final String currentUserId = (FirebaseAuth.instance.currentUser?.uid ?? "").trim();
                              final bool isCreator = group.creatorId.trim() == currentUserId;
                
                              return ListTile(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                                leading: CircleAvatar(
                                  backgroundImage: user.profilePictureUrl != null ? NetworkImage(user.profilePictureUrl!) : null,
                                  child: user.profilePictureUrl == null ? const Icon(Icons.person) : null,
                                ),
                                title: Text(user.displayName),
                                subtitle: Text(user.email, style: const TextStyle(fontSize: 11)),
                                trailing: isMember 
                                    ? Text(l10n.joinedGroupSuccess.split(' ').first, style: const TextStyle(color: Colors.grey, fontSize: 12))
                                    : isInvited 
                                        ? (isCreator 
                                            ? ShadButton.ghost(
                                                onPressed: () async {
                                                  try {
                                                    await _groupService.cancelInvitation(group.groupId, user.uid);
                                                    setDialogState(() {});
                                                  } catch (e) {
                                                    if (!mounted) return;
                                                    ShadToaster.of(context).show(
                                                      ShadToast(description: Text(e.toString()), backgroundColor: Colors.redAccent.shade100),
                                                    );
                                                  }
                                                },
                                                child: Text(l10n.cancel, style: const TextStyle(color: Colors.red, fontSize: 12)),
                                              )
                                            : Text(l10n.invite, style: const TextStyle(color: Colors.grey, fontSize: 12)))
                                        : ShadButton.ghost(
                                            child: Text(l10n.invite),
                                            onPressed: () async {
                                              try {
                                                await _groupService.inviteUserToGroup(group.groupId, group.groupName, user.uid);
                                                if (!mounted) return;
                                                Navigator.of(context).pop();
                                                ShadToaster.of(context).show(
                                                  ShadToast(description: Text(l10n.invitationSent(user.displayName))),
                                                );
                                              } catch (e) {
                                                if (!context.mounted) return;
                                                ShadToaster.of(context).show(
                                                  ShadToast(
                                                    description: Text(e.toString().replaceFirst('Exception: ', '')),
                                                    backgroundColor: Colors.redAccent.shade100,
                                                  ),
                                                );
                                              }
                                            },
                                          ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // Dialog to manage group members
  void _showManageMembersDialog(GroupModel group) {
    final UserService userService = UserService();

    showDialog(
      context: context,
      builder: (context) {
        // Use a StreamBuilder to get live updates of the group (especially members list)
        return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestore.instance.collection('groups').doc(group.groupId).snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
            
            final groupData = snapshot.data!.data();
            if (groupData == null) return const Center(child: Text("Group not found"));
            
            final currentGroup = GroupModel.fromSnapshot(snapshot.data!);
            final String currentUserId = (FirebaseAuth.instance.currentUser?.uid ?? "").trim();
            final String groupCreatorId = currentGroup.creatorId.trim();
            final bool isCreator = groupCreatorId == currentUserId;
            
            // Debugging IDs to console
            debugPrint("[DEBUG] Group: ${currentGroup.groupName}");
            debugPrint("[DEBUG] Group Creator ID: '$groupCreatorId'");
            debugPrint("[DEBUG] My User ID: '$currentUserId'");
            debugPrint("[DEBUG] Is Creator: $isCreator");

            final l10n = AppLocalizations.of(context)!;

            return ShadDialog(
              removeBorderRadiusWhenTiny: false,
              constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.9),
              title: Text(l10n.membersOfGroup(currentGroup.groupName)),
              child: Material(
                color: Colors.transparent,
                child: SizedBox(
                  height: 350,
                  child: FutureBuilder<Map<String, List<UserModel>>>(
                    future: () async {
                      final members = await Future.wait(currentGroup.members.map((uid) => userService.getUserProfile(uid)));
                      final invited = await Future.wait(currentGroup.pendingInvites.map((uid) => userService.getUserProfile(uid)));
                      return {
                        'members': members.whereType<UserModel>().toList(),
                        'invited': invited.whereType<UserModel>().toList(),
                      };
                    }(),
                    builder: (context, profileSnapshot) {
                      if (profileSnapshot.connectionState == ConnectionState.waiting && !profileSnapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      
                      final members = (profileSnapshot.data?['members'] ?? []).whereType<UserModel>().toList();
                      final invited = (profileSnapshot.data?['invited'] ?? []).whereType<UserModel>().toList();
                
                      return ListView(
                        children: [
                          if (members.isNotEmpty) ...[
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                              child: Text(l10n.member.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 11, color: Colors.grey, letterSpacing: 1.1)),
                            ),
                            ...members.map((member) {
                              final bool isMe = member.uid == currentUserId;
                              final bool isThisMemberCreator = member.uid == currentGroup.creatorId;
                              return ListTile(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                                leading: CircleAvatar(
                                  backgroundImage: member.profilePictureUrl != null ? NetworkImage(member.profilePictureUrl!) : null,
                                  child: member.profilePictureUrl == null ? const Icon(Icons.person) : null,
                                ),
                                title: Text(member.displayName + (isMe ? " (You)" : ""),
                                  style: TextStyle(fontWeight: isThisMemberCreator ? FontWeight.bold : FontWeight.normal),
                                ),
                                subtitle: Text(isThisMemberCreator ? l10n.creator : l10n.member),
                                trailing: (isCreator && !isThisMemberCreator)
                                    ? ShadIconButton.destructive(
                                        height: 30,
                                        width: 30,
                                        iconSize: 18,
                                        onPressed: () => _confirmRemoveMember(context, currentGroup, member),
                                        icon: const Icon(Icons.delete_forever_rounded),
                                      )
                                    : null,
                              );
                            }),
                          ],
                          if (invited.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                              child: Text(l10n.pendingInvitations(invited.length).toUpperCase(), 
                                style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 11, color: Colors.grey, letterSpacing: 1.1)),
                            ),
                            ...invited.map((member) {
                              return ListTile(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                                leading: CircleAvatar(
                                  backgroundImage: member.profilePictureUrl != null ? NetworkImage(member.profilePictureUrl!) : null,
                                  backgroundColor: Colors.grey.shade200,
                                  child: member.profilePictureUrl == null ? const Icon(Icons.person) : null,
                                ),
                                title: Text(member.displayName, style: const TextStyle(color: Colors.grey)),
                                subtitle: Text(l10n.invite, style: const TextStyle(fontSize: 11)),
                                trailing: isCreator
                                    ? ShadButton.ghost(
                                        onPressed: () async {
                                          try {
                                            await _groupService.cancelInvitation(currentGroup.groupId, member.uid);
                                          } catch (e) {
                                            if (!context.mounted) return;
                                            ShadToaster.of(context).show(
                                              ShadToast(description: Text(e.toString()), backgroundColor: Colors.redAccent.shade100),
                                            );
                                          }
                                        },
                                        child: Text(l10n.cancel, style: const TextStyle(color: Colors.red, fontSize: 12)),
                                      )
                                    : null,
                              );
                            }),
                          ],
                          if (members.isEmpty && invited.isEmpty)
                             Center(child: Padding(
                               padding: const EdgeInsets.only(top: 20.0),
                               child: Text(l10n.noUsersMatched),
                             )),
                        ],
                      );
                    },
                  ),
                ),
              ),
            );
          }
        );
      },
    );
  }

  void _confirmRemoveMember(BuildContext context, GroupModel group, UserModel member) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (confirmContext) => ShadDialog.alert(
        removeBorderRadiusWhenTiny: false,
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.9),
        title: Text(l10n.removeMember),
        description: Text(l10n.removeMemberConfirm(member.displayName)),
        actions: [
          ShadButton.outline(
            onPressed: () => Navigator.of(confirmContext).pop(),
            child: Text(l10n.cancel),
          ),
          ShadButton.destructive(
            onPressed: () async {
              try {
                await _groupService.removeMember(group.groupId, member.uid);
                if (!context.mounted) return;
                Navigator.of(confirmContext).pop();
                ShadToaster.of(context).show(
                  ShadToast(description: Text(l10n.memberRemoved(member.displayName))),
                );
              } catch (e) {
                if (!context.mounted) return;
                Navigator.of(confirmContext).pop();
                ShadToaster.of(context).show(
                  ShadToast(
                    description: Text(e.toString().replaceFirst('Exception: ', '')),
                    backgroundColor: Colors.redAccent.shade100,
                  ),
                );
              }
            },
            child: Text(l10n.remove),
          ),
        ],
      ),
    );
  }

  void _confirmLeaveGroup(GroupModel group) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context1) => ShadDialog.alert(
        removeBorderRadiusWhenTiny: false,
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.9),
        title: Text(l10n.leaveGroup),
        description: Text(l10n.leaveGroupConfirm(group.groupName)),
        actions: [
          ShadButton.outline(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.cancel),
          ),
          ShadButton.destructive(
            onPressed: () async {
              try {
                await _groupService.leaveGroup(group.groupId);
                if (mounted) {
                  Navigator.of(context).pop();
                  ShadToaster.of(context).show(
                    ShadToast(description: Text(l10n.leftGroupSuccess)),
                  );
                }
              } catch (e) {
                if (mounted) {
                  ShadToaster.of(context).show(
                    ShadToast(
                      description: Text(e.toString().replaceFirst('Exception: ', '')),
                      backgroundColor: Colors.redAccent.shade100,
                    ),
                  );
                }
              }
            },
            child: Text(l10n.leave),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteGroup(GroupModel group) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context1) => ShadDialog.alert(
        removeBorderRadiusWhenTiny: false,
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.9),
        title: Text(l10n.deleteGroup),
        description: Text(l10n.deleteGroupConfirm(group.groupName)),
        actions: [
          ShadButton.outline(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.cancel),
          ),
          ShadButton.destructive(
            onPressed: () async {
              try {
                await _groupService.deleteGroup(group.groupId);
                if (mounted) {
                  Navigator.of(context).pop();
                  ShadToaster.of(context).show(
                    ShadToast(description: Text(l10n.deleteGroupSuccess)),
                  );
                }
              } catch (e) {
                if (mounted) {
                  ShadToaster.of(context).show(
                    ShadToast(
                      description: Text(e.toString().replaceFirst('Exception: ', '')),
                      backgroundColor: Colors.redAccent.shade100,
                    ),
                  );
                }
              }
            },
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
  }

  ///Fetches all member scores to calculate group strength **
  Widget _buildGroupCard(GroupModel group) {
    // Each 'level' for a group requires 1000 points per member.
    // We use the group-specific score which starts at 0 for new groups.
    final int pointsPerLevel = 1000 * group.members.length;
    final double progressInLevel = (group.score % pointsPerLevel) / pointsPerLevel;

    return Card(
      elevation: 4.0,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Material(
              color: Colors.transparent,
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(child: Text(group.currentLanguage.substring(0, 2).toUpperCase())),
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(group.groupName, style: const TextStyle(fontWeight: FontWeight.bold)),
                    if (group.groupMotto != null && group.groupMotto!.isNotEmpty)
                      Text(
                        group.groupMotto!,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w300,
                          color: Colors.grey.shade600,
                        ),
                      ),
                  ],
                ),
                subtitle: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 4,
                  children: [
                    Text(AppLocalizations.of(context)!.groupCodeLabel(group.groupCode), style: const TextStyle(fontSize: 12)),
                    GestureDetector(
                      onTap: () {
                        Clipboard.setData(ClipboardData(text: group.groupCode));
                        ShadToaster.of(context).show(
                          ShadToast(description: Text(AppLocalizations.of(context)!.codeCopied)),
                        );
                      },
                      child: Icon(Icons.copy, size: 14, color: Colors.grey.shade600),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      AppLocalizations.of(context)!.memberCount(group.members.length, group.maxMembers),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ShadIconButton.ghost(
                      icon: const Icon(Icons.person_add_outlined, size: 20),
                      onPressed: () => _showInviteUserDialog(group),
                    ),
                    PopupMenuButton<String>(
                      icon: const Icon(Icons.more_vert),
                      onSelected: (value) {
                        if (value == 'manage') {
                          _showManageMembersDialog(group);
                        } else if (value == 'leave') {
                          _confirmLeaveGroup(group);
                        } else if (value == 'delete') {
                          _confirmDeleteGroup(group);
                        }
                      },
                    itemBuilder: (itemContext) {
                      final String currentUserId = (FirebaseAuth.instance.currentUser?.uid ?? "").trim();
                      final bool isCreator = group.creatorId.trim() == currentUserId;
                      final l10n = AppLocalizations.of(context)!;
                      
                      return [
                        PopupMenuItem(
                          value: 'manage',
                          child: Text(l10n.manageMembers),
                        ),
                        if (isCreator)
                          PopupMenuItem(
                            value: 'delete',
                            child: Text(l10n.deleteGroupMenu, style: const TextStyle(color: Colors.red)),
                          )
                        else
                          PopupMenuItem(
                            value: 'leave',
                            child: Text(l10n.leaveGroupMenu, style: const TextStyle(color: Colors.red)),
                          ),
                      ];
                    },
                  ),
                  const Icon(Icons.arrow_forward_ios, size: 16),
                ],
              ),
              onTap: () {
                if (_currentUser != null && _currentUser!.learningLanguages.isEmpty) {
                  _showNoLearningLanguageWarning(context, _currentUser!);
                  return;
                }

                debugPrint("NAVIGATING: Tapping group ${group.groupName}");
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ClassroomScreen(group: group))
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: AnimatedStrengthBar(progress: progressInLevel),
          )
          ],
        ),
      ),
    );
  }
}