import 'package:athar/core/notification/notification_services.dart';
import 'package:athar/firebase_options.dart';
import 'package:athar/athr_app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await NotificationService.initialize();

  runApp(const AtharApp());
}
