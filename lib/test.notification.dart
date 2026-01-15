import 'package:flutter/material.dart';
import 'package:local_notification/notification_service_local.dart';

class testNotification extends StatelessWidget {
  const testNotification({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          // NotificationService.init();
          NotificationService.show(
            "سڵاو",
            "ئەم نۆتیفیکەیشنێکە لە فلاتەر دا دروستکراوە",
          );
        },
        child: const Text("نۆتیفیکەیشن بنێرە"),
      ),
    );
  }
}
