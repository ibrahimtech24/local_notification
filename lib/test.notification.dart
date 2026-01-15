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
