import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _plugin.initialize(initSettings);

    // Explicitly request permissions on Apple platforms (prevents silent failures)
    final iosPlugin = _plugin
        .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
    final macosPlugin = _plugin
        .resolvePlatformSpecificImplementation<MacOSFlutterLocalNotificationsPlugin>();

    try {
      if (iosPlugin != null) {
        final granted = await iosPlugin.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
        // ignore: avoid_print
        print('DEBUG: iOS notification permission granted = $granted');
      }
      if (macosPlugin != null) {
        final granted = await macosPlugin.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
        // ignore: avoid_print
        print('DEBUG: macOS notification permission granted = $granted');
      }
    } catch (e) {
      // ignore: avoid_print
      print('ERROR: Failed requesting Apple notification permissions: $e');
    }
  }

  static Future<void> scheduleDailyNotification({
    required int id,
    required String title,
    required String body,
    required int hour,
    required int minute,
  }) async {
    final now = tz.TZDateTime.now(tz.local);

    tz.TZDateTime scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );

    final wasInPast = scheduledDate.isBefore(now);
    if (wasInPast) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }

    const androidDetails = AndroidNotificationDetails(
      'medication_channel',
      'Medication Reminders',
      channelDescription: 'Medication reminder notifications',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      // Ensure iOS scheduled notifications have a sound payload
      sound: 'default',
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _plugin.zonedSchedule(
      id,
      title,
      body,
      scheduledDate,
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );

    // ignore: avoid_print
    print(
        "DEBUG: Scheduled $id at $hour:$minute | tz=${tz.local.name} | now=$now | next=$scheduledDate | bumpedToTomorrow=$wasInPast");

    // Debug: dump pending notifications (helps verify iOS actually queued it)
    try {
      final pending = await _plugin.pendingNotificationRequests();
      // ignore: avoid_print
      print('DEBUG: Pending notifications count = ${pending.length}');
      for (final p in pending) {
        // ignore: avoid_print
        print('DEBUG: Pending => id=${p.id} title=${p.title} body=${p.body}');
      }
    } catch (e) {
      // ignore: avoid_print
      print('ERROR: Failed to read pending notifications: $e');
    }
  }

  static Future<void> cancel(int id) async {
    await _plugin.cancel(id);
  }

  static Future<void> cancelAll() async {
    await _plugin.cancelAll();
  }



 static Future<void> showImmediateNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    try {
      // ✅ Check if notifications are allowed (platform-specific)
      final androidPlugin = _plugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();
      final iosPlugin = _plugin
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>();

      bool isAllowed = true;
      if (androidPlugin != null) {
        isAllowed = await androidPlugin.areNotificationsEnabled() ?? true;
      } else if (iosPlugin != null) {
        final granted = await iosPlugin.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
        isAllowed = granted ?? true;
      }

      if (!isAllowed) {
        print(
            "DEBUG: Notifications are disabled by the user. Skipping notification.");
        return;
      }

      const androidDetails = AndroidNotificationDetails(
        'medication_channel',
        'Medication Reminders',
        channelDescription: 'Reminders to take medications',
        importance: Importance.max,
        priority: Priority.high,
      );

      const iosDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      );

      const notificationDetails = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );

      await _plugin.show(
        id,
        title,
        body,
        notificationDetails,
      );
    } catch (e) {
      print("ERROR: Failed to show notification: $e");
    }
  }

  /// Schedules a one-off notification a few seconds from now (useful for testing on iOS).
  static Future<void> scheduleTestInSeconds({
    required int id,
    required String title,
    required String body,
    int secondsFromNow = 10,
  }) async {
    final scheduledDate =
        tz.TZDateTime.now(tz.local).add(Duration(seconds: secondsFromNow));

    const androidDetails = AndroidNotificationDetails(
      'test_channel',
      'Test Notifications',
      channelDescription: 'Test notifications',
      importance: Importance.max,
      priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _plugin.zonedSchedule(
      id,
      title,
      body,
      scheduledDate,
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );

    // ignore: avoid_print
    print('DEBUG: Test scheduled ($id) in $secondsFromNow seconds');
  }


}
