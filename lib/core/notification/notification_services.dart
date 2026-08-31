import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final plugin = FlutterLocalNotificationsPlugin();
static Future<void> initialize() async {
    tz.initializeTimeZones();

    final timezoneInfo = await FlutterTimezone.getLocalTimezone();
    final deviceTimezone = timezoneInfo.identifier;

    const timezoneMap = <String, String>{
      'Eastern European Standard Time': 'Africa/Cairo',
      'Egypt Standard Time': 'Africa/Cairo',
      'Arab Standard Time': 'Asia/Riyadh',
      'Arabian Standard Time': 'Asia/Dubai',
      'Turkey Standard Time': 'Europe/Istanbul',
      'GMT Standard Time': 'Europe/London',
      'W. Europe Standard Time': 'Europe/Berlin',
      'Central Europe Standard Time': 'Europe/Budapest',
      'E. Europe Standard Time': 'Europe/Chisinau',
    };

    final ianaTimezone = timezoneMap[deviceTimezone] ?? deviceTimezone;

    try {
      tz.setLocalLocation(tz.getLocation(ianaTimezone));
      print('Device timezone: $deviceTimezone');
      print('Using timezone: $ianaTimezone');
    } catch (_) {
      // Fallback آمن لو الجهاز رجع اسمًا غير معروف.
      tz.setLocalLocation(tz.getLocation('Africa/Cairo'));
      print('Unknown timezone: $deviceTimezone');
      print('Using fallback timezone: Africa/Cairo');
    }

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();

    await plugin.initialize(
    settings:   const InitializationSettings(
        android: android,
        iOS: ios,
      ),
    );

    final androidPlugin = plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    await androidPlugin?.requestNotificationsPermission();
  }

  static Future<void> scheduleDaily({
    required int hour,
    required int minute,
  }) async {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );

    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    print('Timezone: ${tz.local.name}');
    print('Current: ${tz.TZDateTime.now(tz.local)}');

print('Current: $now');
    print('Selected: $hour:$minute');
    print('Scheduled: $scheduled');

    await plugin.zonedSchedule(
      id: 1001,
      title: 'دعاء اليوم',
      body: 'حان وقت الدعاء وترك أثر جميل',
      scheduledDate: scheduled,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'daily_dua_channel',
          'تذكير الدعاء اليومي',
          channelDescription: 'تذكير يومي بالدعاء',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  static Future<void> cancelDaily() => plugin.cancel(id:  1001);
}
