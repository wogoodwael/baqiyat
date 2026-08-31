import 'package:athar/core/helper/show_top_snack_bar.dart';
import 'package:athar/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:athar/features/auth/presentation/cubit/auth_state.dart';
import 'package:athar/features/auth/signup/signup_screen.dart';
import 'package:athar/features/home/home_shell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController(), password = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  void submit() {
    if (email.text.trim().isEmpty || password.text.isEmpty) {
      showTopSnackBar('أدخل البريد وكلمة المرور', context);
      return;
    }
    context.read<AuthCubit>().signIn(email.text, password.text);
  }

  void continueAsGuest() {
    context.read<AuthCubit>().continueAsGuest();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xfffffcff),
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: BlocListener<AuthCubit, AuthState>(
                listener: (context, state) {
                  if (state is AuthFailure) {
                    showTopSnackBar(state.message, context);
                  } else if (state is AuthAuthenticated) {
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (_) => HomeShell(uid: state.user.uid)));
                  } else if (state is AuthGuest) {
                    final guestUid =
                        context.read<AuthCubit>().repository.currentUser?.uid;

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => HomeShell(uid: guestUid ?? 'guest'),
                      ),
                    );
                  }
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Image.asset(
                      "assets/images/logo_icon.png",
                      height: 100,
                    ),
                    const Text('مرحبًا بك في باقِيات',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 28, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    const Text('سجّل دخولك لتحتفظ بأثر دعائك',
                        textAlign: TextAlign.center),
                    const SizedBox(height: 32),
                    Directionality(
                      textDirection: TextDirection.rtl,
                      child: TextField(
                        controller: email,
                        keyboardType: TextInputType.emailAddress,
                        textDirection: TextDirection.rtl,
                        textAlign: TextAlign.right,
                        decoration: const InputDecoration(
                          labelText: 'البريد الإلكتروني',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Directionality(
                      textDirection: TextDirection.rtl,
                      child: TextField(
                        controller: password,
                        obscureText: _obscurePassword,
                        textDirection: TextDirection.rtl,
                        textAlign: TextAlign.right,
                        decoration: InputDecoration(
                          labelText: 'كلمة المرور',
                          border: const OutlineInputBorder(),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                        ),
                      ),
                    ),
                    Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: TextButton(
                            onPressed: () => context
                                .read<AuthCubit>()
                                .resetPassword(email.text),
                            child: const Text('نسيت كلمة المرور؟'))),
                    const SizedBox(height: 8),
                    BlocBuilder<AuthCubit, AuthState>(
                        builder: (context, state) => FilledButton(
                            onPressed: state is AuthLoading ? null : submit,
                            child: state is AuthLoading
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator())
                                : const Text('تسجيل الدخول'))),
                    const SizedBox(height: 8),
                    // "Continue as guest" button
                    BlocBuilder<AuthCubit, AuthState>(
                      builder: (context, state) => FilledButton.tonal(
                        onPressed:
                            state is AuthGuestLoading ? null : continueAsGuest,
                        child: state is AuthGuestLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator())
                            : const Text('الدخول كزائر'),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextButton(
                        onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const SignupScreen())),
                        child: const Text('ليس لديك حساب؟ إنشاء حساب'))
                  ],
                ),
              ),
            ),
          ),
        ),
      );
}
