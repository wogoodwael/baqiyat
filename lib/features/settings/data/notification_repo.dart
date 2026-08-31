import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> updateNotificationSettings({
  required String uid,
  required bool enabled,
  required int hour,
  required int minute,
}) async {
  final ref = FirebaseFirestore.instance
      .collection('users')
      .doc(uid)
      .collection('settings')
      .doc('notifications');

  await ref.set({
    'enabled': enabled,
    'hour': hour,
    'minute': minute,
  }, SetOptions(merge: true));
}
