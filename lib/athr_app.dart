import 'package:athar/core/theme/app_colors.dart';
import 'package:athar/features/auth/data/repositories/auth_repository.dart';
import 'package:athar/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:athar/features/auth/presentation/cubit/auth_state.dart';
import 'package:athar/features/home/home_shell.dart';
import 'package:athar/splash.dart'; // Import SplashScreen
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AtharApp extends StatelessWidget {
  const AtharApp({super.key});
  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => AuthCubit(AuthRepository()),
        child: ScreenUtilInit(
            designSize: const Size(390, 844),
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (_, __) => BlocBuilder<AuthCubit, AuthState>(
                  builder: (context, state) {
                    return MaterialApp(
                        debugShowCheckedModeBanner: false,
                        title: 'أثر',
                        theme: ThemeData(
                            useMaterial3: true,
                            scaffoldBackgroundColor: Colors.white,
                            colorScheme:
                                ColorScheme.fromSeed(seedColor: forest),
                            fontFamily: GoogleFonts.cairo().fontFamily),
                        home: state is AuthAuthenticated ? HomeShell(uid: state.user.uid):SplashScreen());
                  },
                )),
      );
}

