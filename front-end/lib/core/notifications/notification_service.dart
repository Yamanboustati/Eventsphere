import 'dart:convert';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;
import 'package:permission_handler/permission_handler.dart';

import '../../features/auth/data/datasources/auth_local_data_source.dart';
import '../../firebase_options.dart';
import '../config/app_config.dart';
import '../config/injection_container.dart';

class NotificationService {
  NotificationService._(this.localDataSource);
  static final NotificationService instance = NotificationService._(getIt());

  final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _local =
      FlutterLocalNotificationsPlugin();
  final AuthLocalDataSource localDataSource;

  static final String _apiBase = AppConfig.baseUrl;

  Future<String?> _currentAuthToken() async {
    final token = await localDataSource.getToken();
    return token;
  }

  /// Initialize with userId
  Future<void> init() async {
    // Ensure Firebase initialized
    try {
      Firebase.app();
    } catch (_) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    }

    // Android runtime notification permission (Android 13+)
    if (Platform.isAndroid) {
      final status = await Permission.notification.status;
      if (!status.isGranted) {
        await Permission.notification.request();
      }
    }

    // iOS foreground presentation
    await _fcm.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    // Local notifications init
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidInit);
    await _local.initialize(initSettings);

    // Notification channel for Android
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'high_importance',
      'High Importance Notifications',
      description: 'Used for important notifications.',
      importance: Importance.high,
    );
    await _local
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);

    // Register token with backend
    await _syncTokenWithBackend();

    // Refresh token listener
    _fcm.onTokenRefresh.listen((newToken) async {
      await _registerToken(newToken);
    });

    // Foreground message handler
    FirebaseMessaging.onMessage.listen((RemoteMessage msg) async {
      final n = msg.notification;
      if (n != null) {
        await _local.show(
          n.hashCode,
          n.title,
          n.body,
          const NotificationDetails(
            android: AndroidNotificationDetails(
              'high_importance',
              'High Importance Notifications',
              importance: Importance.high,
              priority: Priority.high,
            ),
          ),
          payload: jsonEncode(msg.data),
        );
      }
    });

    // Background opened notification
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage msg) {
      // Use msg.data for navigation
    });

    // Terminated app opened from notification
    final initial = await _fcm.getInitialMessage();
    if (initial != null) {
      // Handle deep link with initial.data
    }
  }

  Future<void> _syncTokenWithBackend() async {
    final token = await _fcm.getToken();
    if (token != null) {
      await _registerToken(token);
    }
  }

  Future<void> _registerToken(String token) async {
    final auth = await _currentAuthToken();
    try {
      await http.post(
        Uri.parse('$_apiBase/devices/register'),
        headers: {
          'Content-Type': 'application/json',
          if (auth != null) 'Authorization': 'Bearer $auth',
        },
        body: jsonEncode({
          'token': token,
          'platform': Platform.isIOS ? 'ios' : 'android',
        }),
      );
    } catch (_) {
      // log or cache for retry
    }
  }

  Future<void> unregisterTokenOnLogout() async {
    final token = await _fcm.getToken();
    final auth = await _currentAuthToken();
    if (token == null) return;
    try {
      await http.delete(
        Uri.parse('$_apiBase/devices/unregister?$token'),
        headers: {
          'Content-Type': 'application/json',
          if (auth != null) 'Authorization': 'Bearer $auth',
        },
      );
    } catch (_) {}
  }

  Future<void> subscribeToTopic(String topic) => _fcm.subscribeToTopic(topic);
  Future<void> unsubscribeFromTopic(String topic) =>
      _fcm.unsubscribeFromTopic(topic);
}
