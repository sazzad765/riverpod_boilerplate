import 'dart:convert';
import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:service_app/domain/share_pref/shared_pref.dart';
import 'package:service_app/injection_container.dart';
import 'package:service_app/main.dart';
import 'package:service_app/presentation/utils/app_route/app_route.dart';
import 'package:service_app/service/notification_topics.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationService {
  static final FirebaseMessaging messaging = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> initialize() async {
    await requestPermission();
    setupListeners();
    setupLocalNotification();
  }

  static Future<void> subscribe(NotificationTopic topic) async {
    await messaging.subscribeToTopic(topic.name);
  }

  static Future<void> unsubscribe(NotificationTopic topic) async {
    await messaging.unsubscribeFromTopic(topic.name);
  }

  static Future<void> subscribeAll(List<NotificationTopic> topics) async {
    for (final t in topics) {
      await subscribe(t);
    }
  }

  static Future<void> requestPermission() async {
    await messaging.requestPermission(alert: true, badge: true, sound: true);
  }

  static void setupLocalNotification() {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/launcher_icon');

    const DarwinInitializationSettings iosSettings =
        DarwinInitializationSettings(
          requestAlertPermission: true,
          requestBadgePermission: true,
          requestSoundPermission: true,
        );

    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    _localNotificationsPlugin.initialize(
      settings,
      onDidReceiveNotificationResponse: (details) {
        if (details.payload != null) {
          handleNotificationClick(jsonDecode(details.payload!));
        }
      },
    );
  }

  static Future<String?> getToken() async {
    String? token = await messaging.getToken();
    print(token);
    return token;
  }

  static void setupListeners() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      showNotification(message);
    });

    // FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print(".......${message.data}");
      handleNotificationClick(message.data);
    });
  }

  static Future<void> showNotification(RemoteMessage message) async {
    final pref = getIt.get<SharePref>();
    final soundEnabled = await pref.getSoundEnabled() ?? true;
    final enabledTopics = await pref.getEnabledTopics();

    String? topic = message.notification?.android?.channelId;

    if (topic != null && !enabledTopics.contains(topic)) {
      print('Notification ignored for topic: $topic');
      return;
    }

    final androidDetails = AndroidNotificationDetails(
      topic ?? 'default',
      topic?.toUpperCase() ?? 'Servi Notification',
      importance: Importance.max,
      priority: Priority.max,
      playSound: soundEnabled,
      silent: !soundEnabled,
      channelAction: AndroidNotificationChannelAction.createIfNotExists,
    );

    final iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: soundEnabled,
    );

    final platformDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotificationsPlugin.show(
      message.hashCode,
      message.notification?.title,
      message.notification?.body,
      platformDetails,
      payload: jsonEncode(message.data),
    );
  }

  static void handleNotificationClick(Map<String, dynamic> data) {
    if (data['route_name'] == AppRouter.main) {
      Future.delayed(const Duration(milliseconds: 500), () {
        if (appRouter.navigatorKey.currentContext != null) {
          // appRouter.push(LeaveDetailsRoute(id: int.tryParse(data["id"]) ?? 0));
        } else {
          log("Still no context available, skipping navigation.");
        }
      });
    }
  }
}

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {}
