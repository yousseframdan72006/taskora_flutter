import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../networking/api_constants.dart';
import '../networking/dio_factory.dart';
import '../helpers/shared_pref_helper.dart';
import '../routing/app_router.dart';
import '../routing/routes.dart';

// Top-level handler for background messages (must be top-level function)
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  if (kDebugMode) {
    print('🔕 Background message: ${message.notification?.title}');
  }
}

class PushNotificationsService {
  static final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();

  // Define high importance channel for Android
  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'high_importance_channel', // id
    'High Importance Notifications', // title
    description: 'This channel is used for important notifications.', // description
    importance: Importance.max,
    playSound: true,
    enableVibration: true,
  );

  /// Register a callback here to be invoked whenever a foreground notification
  /// arrives. The WorkspaceDashboard uses this to silently refresh the badge.
  /// Example: PushNotificationsService.onNewNotification = () => cubit.load();
  static VoidCallback? onNewNotification;

  // ─── Initialize the whole FCM stack ──────────────────────────────────────
  static Future<void> init() async {
    // Register background handler
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    // Initialize local notifications for foreground popups
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosInit = DarwinInitializationSettings();
    await _localNotifications.initialize(
      const InitializationSettings(android: androidInit, iOS: iosInit),
      onDidReceiveNotificationResponse: (details) {
        // Handle tap on local notification
        if (details.payload != null) {
          final data = json.decode(details.payload!);
          _handleNotificationTapFromData(data);
        }
      },
    );

    // Create the channel on Android
    if (defaultTargetPlatform == TargetPlatform.android) {
      await _localNotifications
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(_channel);
    }

    // Request permission (iOS / Android 13+)
    await _requestPermission();

    // Foreground message handling
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

    // Tapped notification when app is in background (but not terminated)
    FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationTap);

    // Set iOS foreground notification presentation options
    await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    // Token refresh
    _fcm.onTokenRefresh.listen((newToken) async {
      if (kDebugMode) print('🔄 FCM token refreshed');
      await _sendTokenToBackend(newToken);
    });
  }

  // ─── Request permission ───────────────────────────────────────────────────
  static Future<void> _requestPermission() async {
    // FCM permissions
    final settings = await _fcm.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    // Android 13+ specific permission (POST_NOTIFICATIONS)
    if (defaultTargetPlatform == TargetPlatform.android) {
      await _localNotifications
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
          ?.requestNotificationsPermission();
    }

    if (kDebugMode) {
      print('📲 Notification permission: ${settings.authorizationStatus}');
    }
  }

  // ─── Register device token with our backend ───────────────────────────────
  static Future<void> registerDeviceToken() async {
    try {
      final isLoggedIn = await SharedPrefHelper.isLoggedIn();
      if (!isLoggedIn) return;

      final String? token = await _fcm.getToken();
      if (token != null) {
        if (kDebugMode) print('📱 FCM Token: $token');
        await _sendTokenToBackend(token);
      }
    } catch (e) {
      if (kDebugMode) print('❌ Error registering device token: $e');
    }
  }

  // ─── Remove device token on logout ───────────────────────────────────────
  static Future<void> removeDeviceToken() async {
    try {
      final token = await _fcm.getToken();
      if (token == null) return;

      await DioFactory.dio.delete(
        '${ApiConstants.baseUrl}${ApiConstants.removeDeviceToken}',
        data: {'device_token': token},
      );

      await _fcm.deleteToken();
      if (kDebugMode) print('🗑️ FCM token removed');
    } catch (e) {
      if (kDebugMode) print('❌ Error removing device token: $e');
    }
  }

  // ─── Private helpers ──────────────────────────────────────────────────────
  static Future<void> _sendTokenToBackend(String token) async {
    try {
      await DioFactory.dio.post(
        '${ApiConstants.baseUrl}${ApiConstants.registerDeviceToken}',
        data: {
          'device_token': token,
          'platform':
              defaultTargetPlatform.name.toLowerCase(), // 'android' | 'ios'
        },
      );
      if (kDebugMode) print('✅ FCM token registered with backend');
    } catch (e) {
      if (kDebugMode) print('❌ Failed to send token to backend: $e');
    }
  }

  static void _handleForegroundMessage(RemoteMessage message) {
    final notification = message.notification;

    if (notification != null && !kIsWeb) {
      // iOS automatically shows foreground notifications due to setForegroundNotificationPresentationOptions.
      // Android requires local_notifications to show the banner.
      if (defaultTargetPlatform == TargetPlatform.android) {
        _localNotifications.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(
              _channel.id,
              _channel.name,
              channelDescription: _channel.description,
              importance: Importance.max,
              priority: Priority.high,
              icon: '@mipmap/ic_launcher',
            ),
          ),
          payload: json.encode(message.data),
        );
      }

      // Notify any live listener (e.g. dashboard badge refresh)
      onNewNotification?.call();
    }
  }

  static void _handleNotificationTap(RemoteMessage message) {
    _handleNotificationTapFromData(message.data);
  }

  /// Routes the user to the relevant screen based on notification [type].
  ///
  /// Supported types:
  /// task_assigned / task_status_changed / task_updated / comment_added
  ///   → TaskDetailsScreen
  /// task_deleted
  ///   → ProjectDetailsScreen (or ProjectsList if no projectId)
  /// project_created / project_assigned / project_updated
  ///   → ProjectDetailsScreen
  /// project_deleted / removed_from_project
  ///   → ProjectsListScreen
  /// invite_received
  ///   → InvitesListScreen
  /// invite_response
  ///   → WorkspaceDashboardScreen
  /// removed_from_workspace
  ///   → InvitesListScreen (clears stack)
  static void _handleNotificationTapFromData(Map<String, dynamic> data) {
    final type = data['type'] as String?;

    if (kDebugMode) {
      print('👆 Notification tapped | type=$type | data=${json.encode(data)}');
    }

    final navigator = AppRouter.navigatorKey.currentState;
    if (navigator == null) return;

    switch (type) {
      // ── Task notifications ────────────────────────────────────────────────
      case 'task_assigned':
      case 'task_status_changed':
      case 'task_updated':
      case 'comment_added':
        final taskId = data['task_id'] as String?;
        if (taskId != null) {
          navigator.pushNamed(Routes.taskDetails, arguments: taskId);
        }
        break;

      case 'task_deleted':
        final projectId = data['project_id'] as String?;
        if (projectId != null) {
          navigator.pushNamed(Routes.projectDetails, arguments: projectId);
        } else {
          navigator.pushNamed(Routes.projectsList);
        }
        break;

      // ── Project notifications ─────────────────────────────────────────────
      case 'project_created':
      case 'project_assigned':
      case 'project_updated':
        final projectId = data['project_id'] as String?;
        if (projectId != null) {
          navigator.pushNamed(Routes.projectDetails, arguments: projectId);
        } else {
          navigator.pushNamed(Routes.projectsList);
        }
        break;

      case 'project_deleted':
      case 'removed_from_project':
        navigator.pushNamed(Routes.projectsList);
        break;

      // ── Invite notifications ──────────────────────────────────────────────
      case 'invite_received':
        navigator.pushNamed(Routes.invitesList);
        break;

      case 'invite_response':
        // Admin gets this → go to dashboard to see team status
        navigator.pushNamed(Routes.workspaceDashboard);
        break;

      // ── Workspace removal ─────────────────────────────────────────────────
      case 'removed_from_workspace':
        // User was kicked → clear entire stack and show workspace setup
        navigator.pushNamedAndRemoveUntil(
          Routes.createWorkspace,
          (route) => false,
        );
        break;

      default:
        // Unknown type → general notifications list
        navigator.pushNamed(Routes.notificationsList);
        break;
    }
  }
}
