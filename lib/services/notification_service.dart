import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../features/chat/screens/classroom_screen.dart';
import '../main.dart';
import '../models/group_model.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // If you're going to use other Firebase services in the background, such as Firestore,
  // make sure you call `Firebase.initializeApp()` first.
  debugPrint("Handling a background message: ${message.messageId}");
}

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Define the "High Importance" channel for Android
  final AndroidNotificationChannel _androidChannel = const AndroidNotificationChannel(
    'high_importance_channel', // id
    'High Importance Notifications', // title
    description: 'This channel is used for important notifications.',
    importance: Importance.max,
    playSound: true,
  );

  Future<void> initialize() async {
    // 1. Request Permission
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      debugPrint('User granted permission for notifications');
    }

    // 2. Set iOS Foreground Notification Options
    // This allows the OS to show an alert even if the app is in foreground
    await _firebaseMessaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    // 3. Setup Android Channel
    await _localNotifications
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_androidChannel);

    // 4. Register Background Handler
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // 5. Handle Foreground Messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      RemoteNotification? notification = message.notification;
      
      // Filter out notifications for messages the current user sent
      final currentUserId = _auth.currentUser?.uid;
      final senderId = message.data['senderId'];
      
      if (senderId != null && senderId == currentUserId) {
        debugPrint("Skipping foreground notification for self-sent message.");
        return;
      }

      // On iOS, setForegroundNotificationPresentationOptions handles the UI alert
      // On Android, we manually show the notification via local_notifications
      if (notification != null && defaultTargetPlatform == TargetPlatform.android) {
        _localNotifications.show(
          id: notification.hashCode,
          title: notification.title,
          body: notification.body,
          notificationDetails: NotificationDetails(
            android: AndroidNotificationDetails(
              _androidChannel.id,
              _androidChannel.name,
              channelDescription: _androidChannel.description,
              icon: '@mipmap/ic_launcher',
              importance: Importance.max,
              priority: Priority.high,
            ),
          ),
        );
      }
    });

    // 6. Handle Notification Clicks
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);
    
    // Check for initial message
    _firebaseMessaging.getInitialMessage().then((message) {
      if (message != null) {
        debugPrint("APP OPENED FROM TERMINATED STATE VIA NOTIFICATION");
        _handleMessage(message);
      }
    });

    // 7. FCM Token Management
    await _setupToken();
  }

  // Add a clear method for hot restarts
  void clearNotificationState() {
     // This could be used to clear any cached notification data if necessary
  }

  Future<void> _setupToken() async {
    try {
      // On iOS, we must get the APNS token before getting the FCM token.
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        String? apnsToken = await _firebaseMessaging.getAPNSToken();
        
        // On real devices, it might take a moment. On simulators, it stays null.
        if (apnsToken == null) {
          debugPrint("APNS token not yet available. Retrying once...");
          await Future.delayed(const Duration(seconds: 2));
          apnsToken = await _firebaseMessaging.getAPNSToken();
        }

        if (apnsToken == null) {
          debugPrint("Failed to get APNS token. FCM token retrieval skipped (common on simulators).");
          return; 
        }
      }

      final String? fcmToken = await _firebaseMessaging.getToken();
      if (fcmToken != null) {
        debugPrint("FCM Token: $fcmToken");
        await _saveTokenToDatabase(fcmToken);
      }

      _firebaseMessaging.onTokenRefresh.listen(_saveTokenToDatabase);
    } catch (e) {
      debugPrint("Error during FCM token setup: $e");
    }
  }

  Future<void> _saveTokenToDatabase(String token) async {
    final User? currentUser = _auth.currentUser;
    if (currentUser != null) {
      try {
        final String deviceLanguage = WidgetsBinding.instance.platformDispatcher.locale.languageCode;
        await _firestore.collection('users').doc(currentUser.uid).update({
          'fcmToken': token,
          'deviceLanguage': deviceLanguage,
        });
        debugPrint("FCM token saved to Firestore.");
      } catch (e) {
        debugPrint("Error saving FCM token: $e");
      }
    }
  }

  void _handleMessage(RemoteMessage message) async {
    debugPrint("Handling notification click: ${message.data}");
    
    final type = message.data['type'];
    final groupId = message.data['groupId'] ?? message.data['referenceId'];
    
    if (type == 'match_invite' || type == 'invite' || type == 'chat') {
      if (groupId != null && groupId.toString().isNotEmpty) {
        // Wait for the navigator to be ready
        int attempts = 0;
        while (navigatorKey.currentState == null && attempts < 20) {
          await Future.delayed(const Duration(milliseconds: 500));
          attempts++;
        }

        if (navigatorKey.currentState == null) return;

        // Wait for Auth
        if (_auth.currentUser == null) {
          await _auth.authStateChanges().firstWhere((user) => user != null).timeout(const Duration(seconds: 5));
        }

        try {
          final groupDoc = await _firestore.collection('groups').doc(groupId).get();
          
          if (groupDoc.exists) {
            final group = GroupModel.fromSnapshot(groupDoc);
            
            WidgetsBinding.instance.addPostFrameCallback((_) {
              navigatorKey.currentState?.push(
                MaterialPageRoute(builder: (context) => ClassroomScreen(group: group)),
              );
            });
          }
        } catch (e) {
          debugPrint("Error navigating from notification: $e");
        }
      }
    }
  }

  Future<void> subscribeToGroup(String groupId) async {
    try {
      if (defaultTargetPlatform == TargetPlatform.iOS || defaultTargetPlatform == TargetPlatform.macOS) {
        final apnsToken = await _firebaseMessaging.getAPNSToken();
        if (apnsToken == null) return;
      }
      await _firebaseMessaging.subscribeToTopic('group_$groupId');
    } catch (e) {
      debugPrint("Error subscribing to group topic: $e");
    }
  }

  Future<void> unsubscribeFromGroup(String groupId) async {
    try {
      await _firebaseMessaging.unsubscribeFromTopic('group_$groupId');
    } catch (e) {
      debugPrint("Error unsubscribing from group topic: $e");
    }
  }
}
