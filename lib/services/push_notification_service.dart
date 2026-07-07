import 'dart:async';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:gift_box/firebase_options.dart';

const _androidChannelId = 'giftbox_default';
const _androidChannelName = 'GiftBox';
const _initTimeout = Duration(seconds: 12);

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  }
}

typedef PushTokenHandler = Future<void> Function(String token);

class PushNotificationService {
  PushNotificationService._();

  static final PushNotificationService instance = PushNotificationService._();

  FirebaseMessaging? _messaging;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  bool _ready = false;
  String? _lastToken;
  PushTokenHandler? _onToken;

  bool get isReady => _ready;
  String? get lastToken => _lastToken;

  Future<void> init({PushTokenHandler? onToken}) async {
    if (onToken != null) {
      _onToken = onToken;
    }
    if (_ready) return;

    try {
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
    } catch (e) {
      debugPrint('FCM background handler skipped: $e');
    }

    try {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        ).timeout(_initTimeout);
      }
    } catch (e) {
      debugPrint('Push notifications disabled (Firebase not configured): $e');
      return;
    }

    try {
      _messaging = FirebaseMessaging.instance;

      const initSettings = InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      );
      await _localNotifications.initialize(initSettings);

      if (Platform.isAndroid) {
        const channel = AndroidNotificationChannel(
          _androidChannelId,
          _androidChannelName,
          description: 'GiftBox notifications',
          importance: Importance.high,
        );
        await _localNotifications
            .resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin>()
            ?.createNotificationChannel(channel);

        await _localNotifications
            .resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin>()
            ?.requestNotificationsPermission()
            .timeout(_initTimeout);
      }

      await _messaging!
          .requestPermission(
            alert: true,
            badge: true,
            sound: true,
          )
          .timeout(_initTimeout);

      FirebaseMessaging.onMessage.listen(_showForegroundNotification);
      _messaging!.onTokenRefresh.listen(_handleToken);

      await _syncToken();
      _ready = true;
    } catch (e) {
      debugPrint('Push notification setup skipped: $e');
      _messaging = null;
    }
  }

  Future<void> syncToken() async {
    if (!_ready) return;
    await _syncToken();
  }

  void bindTokenHandler(PushTokenHandler? handler) {
    _onToken = handler;
    final token = _lastToken;
    if (token != null && handler != null) {
      handler(token);
    }
  }

  Future<void> clearToken() async {
    _lastToken = null;
    if (!_ready || _messaging == null) return;

    try {
      await _messaging!.deleteToken();
    } catch (_) {}
  }

  Future<void> _syncToken() async {
    final messaging = _messaging;
    if (messaging == null) return;

    try {
      final token = await messaging.getToken().timeout(_initTimeout);
      if (token != null) {
        await _handleToken(token);
      }
    } catch (e) {
      debugPrint('FCM token error: $e');
    }
  }

  Future<void> _handleToken(String token) async {
    if (token == _lastToken) return;
    _lastToken = token;
    await _onToken?.call(token);
  }

  Future<void> _showForegroundNotification(RemoteMessage message) async {
    final notification = message.notification;
    if (notification == null) return;

    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        _androidChannelId,
        _androidChannelName,
        importance: Importance.high,
        priority: Priority.high,
      ),
    );

    await _localNotifications.show(
      notification.hashCode,
      notification.title,
      notification.body,
      details,
    );
  }
}
