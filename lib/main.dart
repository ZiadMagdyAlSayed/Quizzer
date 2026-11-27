import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quizer/core/theme/app_theme.dart';
import 'package:quizer/features/quiz/presentation/cubit/quiz_cubit.dart';
import 'package:quizer/features/splash/presentation/splash_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(
    // connecting cubit to app
    BlocProvider(
      create: (context) => QuizCubit(),
      child: const MyApp(),
    ),);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
        // to setup the theme for all app
         theme:  AppTheme.lightTheme,
          debugShowCheckedModeBanner: false,
          home: child,
        );
      },
      child: SplashScreen(),
    );
  }
}