import 'package:athar/core/notification/daily_duas.dart';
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

  /// يجدول تذكيرًا لكل شخص مفعّل عنده التذكير، باسمه ودعاء مختلف كل يوم.
  /// iOS بيحتفظ بحد أقصى 64 إشعار مجدول، فبنجدول أقرب [daysAhead] يوم
  /// ونجدد الجدولة كل ما التطبيق يتفتح.
  static Future<void> scheduleDaily({
    required int hour,
    required int minute,
    required List<String> personNames,
    int daysAhead = 14,
  }) async {
    await cancelDaily();
    final now = tz.TZDateTime.now(tz.local);
    var firstDay = tz.TZDateTime(tz.local, now.year, now.month, now.day, hour, minute);
    if (firstDay.isBefore(now)) {
      firstDay = firstDay.add(const Duration(days: 1));
    }

    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'daily_dua_channel',
        'تذكير الدعاء اليومي',
        channelDescription: 'تذكير يومي بالدعاء',
        importance: Importance.high,
        priority: Priority.high,
      ),
      iOS: DarwinNotificationDetails(),
    );

    if (personNames.isEmpty) {
      await plugin.zonedSchedule(
        id: 1001,
        title: 'دعاء اليوم',
        body: 'حان وقت الدعاء وترك أثر جميل',
        scheduledDate: firstDay,
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.time,
      );
      return;
    }

    // iOS حدّه 64 إشعارًا مجدولًا، فنقلل الأيام لو الأشخاص كتير.
    final maxDays = 60 ~/ personNames.length;
    final effectiveDays = daysAhead < maxDays ? daysAhead : maxDays;
    var id = 1001;
    for (var day = 0; day < effectiveDays; day++) {
      final date = firstDay.add(Duration(days: day));
      for (var i = 0; i < personNames.length; i++) {
        final name = personNames[i];
        await plugin.zonedSchedule(
          id: id++,
          title: 'ادعي لـ$name 🤲',
          body: duaForDay(personName: name, date: date, personIndex: i),
          scheduledDate: date,
          notificationDetails: details,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        );
      }
    }
  }

  static Future<void> cancelDaily() async {
    final pending = await plugin.pendingNotificationRequests();
    for (final request in pending) {
      if (request.id >= 1001) await plugin.cancel(id: request.id);
    }
  }
}
