import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lingua_leap/features/chat/screens/classroom_screen.dart';
import 'package:lingua_leap/features/groups/services/groups/screens/groups_screen.dart';
import 'package:lingua_leap/features/learning/services/screens/lesson_list_screen.dart';
import 'package:lingua_leap/models/group_model.dart';
import 'package:lingua_leap/models/notification_model.dart';
import 'package:lingua_leap/models/topic_model.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import '../../../l10n/app_localizations.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key, required this.missedMessages});
  final int missedMessages;

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  Stream<List<NotificationModel>> _getNotificationsStream() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return Stream.value([]);
    return FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('notifications')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) {
      final all = snapshot.docs.map((doc) => NotificationModel.fromSnapshot(doc)).toList();
      // Filter based on whether we are looking for invites (type 1) or daily practice (type 2)
      if (widget.missedMessages == 1) {
        return all.where((n) => n.type == NotificationType.matchInvite || n.type == NotificationType.invite).toList();
      } else {
        return all.where((n) => n.type == NotificationType.promo).toList();
      }
    });
  }

  Future<void> _markAllAsRead() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    final batch = FirebaseFirestore.instance.batch();
    final notifications = await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('notifications')
        .where('isRead', isEqualTo: false)
        .get();

    for (var doc in notifications.docs) {
      batch.update(doc.reference, {'isRead': true});
    }

    await batch.commit();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.missedMessages == 2 ? l10n.missedTopics : l10n.notifications,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        actions: [
          StreamBuilder<List<NotificationModel>>(
            stream: _getNotificationsStream(),
            builder: (context, snapshot) {
              final unreadCount = snapshot.data?.where((n) => !n.isRead).length ?? 0;
              if (unreadCount == 0) return const SizedBox.shrink();
              return ShadButton.ghost(
                onPressed: _markAllAsRead,
                child: Text(l10n.markAllAsRead, style: const TextStyle(fontSize: 13)),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          // Trigger a manual rebuild of the stream
          setState(() {});
          await Future.delayed(const Duration(seconds: 1));
        },
        child: StreamBuilder<List<NotificationModel>>(
          stream: _getNotificationsStream(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.7,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(LucideIcons.bellOff, size: 64, color: Colors.grey.shade300),
                          const SizedBox(height: 16),
                          Text(
                            widget.missedMessages == 1 ? l10n.noNotificationsYet : l10n.noMissedTopics,
                            style: TextStyle(color: Colors.grey.shade500, fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }

            final notifications = snapshot.data!;

            return AnimationLimiter(
              child: ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: notifications.length,
                itemBuilder: (context, index) {
                  final notification = notifications[index];
                  return AnimationConfiguration.staggeredList(
                    position: index,
                    duration: const Duration(milliseconds: 375),
                    child: SlideAnimation(
                      verticalOffset: 50.0,
                      child: FadeInAnimation(
                        child: _buildNotificationCard(notification),
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildNotificationCard(NotificationModel notification) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final timeStr = DateFormat.jm().format(notification.timestamp.toDate());
    final dateStr = _getFormattedDate(notification.timestamp.toDate(), l10n);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: GestureDetector(
        onTap: () async {
          try {
            final uid = FirebaseAuth.instance.currentUser?.uid;
            if (uid == null) return;

            await FirebaseFirestore.instance
                .collection('users')
                .doc(uid)
                .collection('notifications')
                .doc(notification.id)
                .update({'isRead': true});
          } catch (e) {
            debugPrint("Error updating notification: $e");
            // If it's a permission error, we still want to navigate 
            // but inform the developer
          }

          if (!mounted) return;

          if (notification.type == NotificationType.invite) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const GroupsScreen()));
          } else if (notification.type == NotificationType.matchInvite) {
            // Fetch the group and navigate to the match room
            final groupDoc = await FirebaseFirestore.instance
                .collection('groups')
                .doc(notification.referenceId)
                .get();

            if (groupDoc.exists && mounted) {
              final group = GroupModel.fromSnapshot(groupDoc);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ClassroomScreen(group: group)),
              );
            }
          } else if (notification.type == NotificationType.promo) {
            // Navigate to Topic Lessons
            final topicDoc = await FirebaseFirestore.instance
                .collection('learning_topics')
                .doc(notification.referenceId)
                .get();

            if (topicDoc.exists && mounted) {
              final topic = TopicModel.fromSnapshot(topicDoc);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => LessonListScreen(topic: topic)),
              );
            }
          }
        },
        child: ShadCard(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: _getIconColor(notification.type, notification.isRead).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  _getIconForType(notification.type),
                  color: _getIconColor(notification.type, notification.isRead),
                  size: 20,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            _getTypeLabel(notification.type, l10n),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: notification.isRead ? Colors.grey : colorScheme.primary,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          "$dateStr • $timeStr",
                          style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      notification.message,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.4,
                        fontWeight: notification.isRead ? FontWeight.normal : FontWeight.w600,
                        color: notification.isRead ? Colors.grey.shade700 : Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
              if (!notification.isRead)
                Container(
                  margin: const EdgeInsets.only(left: 8, top: 20),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: colorScheme.primary,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  String _getFormattedDate(DateTime date, AppLocalizations l10n) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final aDate = DateTime(date.year, date.month, date.day);

    if (aDate == today) return l10n.today;
    if (aDate == yesterday) return l10n.yesterday;
    return DateFormat.yMMMd().format(date);
  }

  String _getTypeLabel(NotificationType type, AppLocalizations l10n) {
    switch (type) {
      case NotificationType.invite:
        return l10n.groupInvitation;
      case NotificationType.matchInvite:
        return l10n.gameChallenge;
      case NotificationType.promo:
        return l10n.dailyPractice;
      case NotificationType.alert:
        return l10n.systemAlert;
      default:
        return "";
    }
  }

  Color _getIconColor(NotificationType type, bool isRead) {
    if (isRead) return Colors.grey;
    switch (type) {
      case NotificationType.invite:
        return Colors.green;
      case NotificationType.matchInvite:
        return Colors.orange;
      case NotificationType.promo:
        return Colors.orange;
      case NotificationType.alert:
        return Colors.red;
      default:
        return Colors.blue;
    }
  }

  IconData _getIconForType(NotificationType type) {
    switch (type) {
      case NotificationType.invite:
        return LucideIcons.userPlus;
      case NotificationType.matchInvite:
        return LucideIcons.gamepad2;
      case NotificationType.promo:
        return LucideIcons.sparkles;
      case NotificationType.alert:
        return LucideIcons.info;
      default:
        return LucideIcons.bell;
    }
  }
}
