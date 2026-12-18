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
                            scaffoldBackgroundColor: cream,
                            colorScheme:
                                ColorScheme.fromSeed(seedColor: forest),
                            fontFamily: GoogleFonts.cairo().fontFamily,
                            cardTheme: CardThemeData(
                              color: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                                side: const BorderSide(color: Color(0xFFE7DFC9)),
                              ),
                            ),
                            appBarTheme: const AppBarTheme(
                              backgroundColor: cream,
                              elevation: 0,
                              foregroundColor: forest,
                            ),
                            navigationBarTheme: NavigationBarThemeData(
                              backgroundColor: Colors.white,
                              indicatorColor: const Color(0xFFD9EBDD),
                              labelTextStyle: WidgetStateProperty.all(
                                  const TextStyle(fontSize: 12)),
                            ),
                            filledButtonTheme: FilledButtonThemeData(
                              style: FilledButton.styleFrom(
                                backgroundColor: forest,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16)),
                              ),
                            )),
                        home: state is AuthAuthenticated ? HomeShell(uid: state.user.uid):SplashScreen());
                  },
                )),
      );
}

