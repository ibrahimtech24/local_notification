import 'package:flutter/material.dart';
import 'package:local_notification/notification_service_local.dart';
import 'package:local_notification/test.notification.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: testNotification());
  }
}
