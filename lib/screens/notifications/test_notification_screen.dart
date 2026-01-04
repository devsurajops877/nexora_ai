import 'package:flutter/material.dart';
import '../../services/notification/local_notification_service.dart';

class TestNotificationScreen extends StatelessWidget {
  const TestNotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Test Notification")),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            await LocalNotificationService.showNotification(
              title: "NEXORA Test",
              body: "This is a test notification",
            );
          },
          child: const Text("Send Test Notification"),
        ),
      ),
    );
  }
}

