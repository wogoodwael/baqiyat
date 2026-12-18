import 'package:athar/core/notification/notification_services.dart';
import 'package:athar/firebase_options.dart';
import 'package:athar/athr_app.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await NotificationService.initialize();
  await _renewDailyReminder();

  runApp(const AtharApp());
}

/// الإشعارات بتتجدول لأقرب 14 يوم بس (حد iOS)، فنجددها كل ما التطبيق يفتح
/// عشان التذكير ما يقفش بعد أسبوعين.
Future<void> _renewDailyReminder() async {
  try {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    final settings = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('settings')
        .doc('notifications')
        .get();
    final data = settings.data();
    if (data == null || data['enabled'] != true) return;
    final hour = data['hour'];
    final minute = data['minute'];
    if (hour is! int || minute is! int) return;
    final people = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('people')
        .get();
    final names = people.docs
        .where((d) => d.data()['reminder'] != false)
        .map((d) => (d.data()['name'] ?? '').toString())
        .where((n) => n.isNotEmpty)
        .toList();
    await NotificationService.scheduleDaily(
      hour: hour,
      minute: minute,
      personNames: names,
    );
  } catch (_) {
    // تجديد التذكير ما يعطّلش فتح التطبيق.
  }
}
