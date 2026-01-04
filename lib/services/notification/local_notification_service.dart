import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class LocalNotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  /// INIT
  static Future<void> init() async {
    const AndroidInitializationSettings androidInit =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings settings =
        InitializationSettings(android: androidInit);

    await _plugin.initialize(settings);
  }

  /// REMINDER SOUND
  static Future<void> showReminderNotification() async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'nexora_reminder',
      'Nexora Reminders',
      channelDescription: 'Daily goal reminder',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      sound: RawResourceAndroidNotificationSound('reminder'),
      enableVibration: true,
    );

    const NotificationDetails details =
        NotificationDetails(android: androidDetails);

    await _plugin.show(
      0,
      'NEXORA Reminder',
      'Stay consistent with your goals 💪',
      details,
    );
  }

  /// SUCCESS SOUND
  static Future<void> showSuccessNotification() async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'nexora_success',
      'Nexora Success',
      channelDescription: 'Goal completed sound',
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
      sound: RawResourceAndroidNotificationSound('success'),
    );

    const NotificationDetails details =
        NotificationDetails(android: androidDetails);

    await _plugin.show(
      1,
      'Goal Completed 🎯',
      'Great job! You completed your goal!',
      details,
    );
  }
}
