import '../platform/platform_service.dart';
import 'local_notification_service.dart';

class NotificationService {
  static Future<void> initialize() async {
    if (PlatformService.isMobile) {
      await LocalNotificationService.init();
    }
  }

  static Future<void> testReminder() async {
    if (PlatformService.isMobile) {
      await LocalNotificationService.showReminderNotification();
    }
  }

  static Future<void> testSuccess() async {
    if (PlatformService.isMobile) {
      await LocalNotificationService.showSuccessNotification();
    }
  }
}
