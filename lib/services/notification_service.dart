import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
  FlutterLocalNotificationsPlugin();

  static const int _waterReminderId = 1001;

  // ================= INIT =================
  static Future<void> init() async {
    tz.initializeTimeZones();

    const androidSettings =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    const settings = InitializationSettings(android: androidSettings);

    await _plugin.initialize(settings);
  }

  // ================= DAILY REMINDERS =================
  static Future<void> scheduleDailyWaterReminders() async {
    await cancelWaterReminders(); // avoid duplicates

    final now = tz.TZDateTime.now(tz.local);

    // 🔔 4 gentle reminders
    final reminderHours = [9, 12, 16, 20];

    for (int i = 0; i < reminderHours.length; i++) {
      var scheduledTime = tz.TZDateTime(
        tz.local,
        now.year,
        now.month,
        now.day,
        reminderHours[i],
      );

      if (scheduledTime.isBefore(now)) {
        scheduledTime = scheduledTime.add(const Duration(days: 1));
      }

      await _plugin.zonedSchedule(
        _waterReminderId + i,
        '💧 Water Reminder',
        'Time to drink water and stay hydrated!',
        scheduledTime,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'water_channel',
            'Water Reminders',
            importance: Importance.max,
            priority: Priority.high,
          ),
        ),
        androidAllowWhileIdle: true,
        uiLocalNotificationDateInterpretation:
        UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: DateTimeComponents.time,
      );
    }
  }

  // ================= CANCEL =================
  static Future<void> cancelWaterReminders() async {
    for (int i = 0; i < 4; i++) {
      await _plugin.cancel(_waterReminderId + i);
    }
  }
}
