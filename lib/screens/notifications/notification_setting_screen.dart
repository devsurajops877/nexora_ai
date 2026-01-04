import 'package:flutter/material.dart';
import '../../services/notification/notification_service.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  bool enabled = true;
  TimeOfDay reminderTime = const TimeOfDay(hour: 9, minute: 0);

  @override
  void initState() {
    super.initState();
    NotificationService.initialize();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notification Settings")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SwitchListTile(
              title: const Text("Enable Notifications"),
              value: enabled,
              onChanged: (v) => setState(() => enabled = v),
            ),
            ListTile(
              title: const Text("Reminder Time"),
              subtitle: Text(reminderTime.format(context)),
              trailing: const Icon(Icons.access_time),
              onTap: pickTime,
            ),
            const SizedBox(height: 24),

            /// REMINDER TEST
            ElevatedButton.icon(
              onPressed: enabled
                  ? () => NotificationService.testReminder()
                  : null,
              icon: const Icon(Icons.notifications_active),
              label: const Text("Test Reminder Sound"),
            ),

            const SizedBox(height: 12),

            /// SUCCESS TEST
            ElevatedButton.icon(
              onPressed: enabled
                  ? () => NotificationService.testSuccess()
                  : null,
              icon: const Icon(Icons.celebration),
              label: const Text("Test Success Sound"),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: reminderTime,
    );
    if (picked != null) {
      setState(() => reminderTime = picked);
    }
  }
}
