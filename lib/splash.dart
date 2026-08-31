import 'package:athar/core/theme/app_colors.dart';
import 'package:athar/features/auth/login/login_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late final Future<void> _navigationFuture;

  @override
  void initState() {
    super.initState();
    // Store the future so it can be cancelled in dispose if needed
    _navigationFuture = Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const LoginScreen())
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: creamLight,
        body: Center(child: Image.asset("assets/images/logo_full.png")));
  }
}
