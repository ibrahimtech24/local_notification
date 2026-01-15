# local_notification

پڕۆژەیەکی Flutter بۆ دروستکردنی نۆتیفیکەیشنی خۆماڵی (Local Notifications)

## پێشمەرجەکان

پێویستە ئەم پاکێجە نمونە بە پڕۆژەکەت زیاد بکەیت:

```yaml
dependencies:
  flutter_local_notifications: ^latest_version
```

## بەشەکانی کۆد

### 1. سەرەتاکردنی پڕۆژە (main.dart)

ئەم فایلە خاڵی دەستپێکی ئەپەکەیە و سەرەتا بە سیستمی نۆتیفیکەیشن دەکات:

```dart
import 'package:flutter/material.dart';
import 'package:local_notification/notification_service_local.dart';
import 'package:local_notification/test.notification.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init();  // سەرەتاکردنی سیستمی نۆتیفیکەیشن
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: testNotification());
  }
}
```

### 2. سەرڤیسی نۆتیفیکەیشن (notification_service_local.dart)

ئەم کڵاسە هەموو ئەرکەکانی نۆتیفیکەیشن بەڕێوە دەبات:

```dart
import 'dart:io';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();
  static bool _ready = false;

  // سەرەتاکردنی سیستمی نۆتیفیکەیشن
  static Future<void> init() async {
    try {
      // داواکردنی مۆڵەت بۆ ئەندرۆید 13+
      if (Platform.isAndroid) {
        final androidPlugin = _plugin
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >();
        await androidPlugin?.requestNotificationsPermission();
      }

      // ڕێکخستنەکانی سەرەتایی بۆ ئەندرۆید و iOS
      await _plugin.initialize(
        const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
          iOS: DarwinInitializationSettings(
            requestAlertPermission: true,
            requestBadgePermission: true,
            requestSoundPermission: true,
          ),
        ),
        onDidReceiveNotificationResponse: (_) {},
      );
      _ready = true;
    } catch (e) {
      print('Notification init error: $e');
      _ready = false;
    }
  }

  // پیشاندانی نۆتیفیکەیشن
  static Future<void> show(
    String title,
    String body, {
    int id = 0,
    String? icon,
  }) async {
    if (!_ready) {
      print('Notification service not ready, reinitializing...');
      await init();
    }

    try {
      await _plugin.show(
        id,
        title,
        body,
        NotificationDetails(
          android: AndroidNotificationDetails(
            'channel_id',
            'Default Channel',
            channelDescription: 'Default notification channel',
            importance: Importance.max,
            priority: Priority.high,
            playSound: true,
            icon: icon ?? '@drawable/notification_icon',
          ),
          iOS: DarwinNotificationDetails(
            presentAlert: true,
            presentBadge: true,
            presentSound: true,
          ),
        ),
      );
      print('Notification shown: $title - $body');
    } catch (e) {
      print('Error showing notification: $e');
    }
  }

  // سڕینەوەی نۆتیفیکەیشن
  static Future<void> cancel(int id) => _plugin.cancel(id);
  
  // سڕینەوەی هەموو نۆتیفیکەیشنەکان
  static Future<void> cancelAll() => _plugin.cancelAll();
}
```

### 3. پەیجی تاقیکردنەوە (test.notification.dart)

پەیجێکی سادە بۆ تاقیکردنەوەی نۆتیفیکەیشن:

```dart
import 'package:flutter/material.dart';
import 'package:local_notification/notification_service_local.dart';

class testNotification extends StatelessWidget {
  const testNotification({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () => NotificationService.show(
          'سڵاو',
          'ئەم ئاگادارییە بۆ تاقیکردنەوە دروست کراوە',
          icon: '@drawable/notification_icon',
        ),
        child: const Text("نۆتیفیکەیشن بنێرە"),
      ),
    );
  }
}
```
