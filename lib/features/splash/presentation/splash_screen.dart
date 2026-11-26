import 'package:flutter/material.dart';
import 'package:quizer/core/theme/app_colors.dart';
import 'package:quizer/features/home/presentation/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // @override
  // void initState() {
  //   super.initState();

  //   Future.delayed(const Duration(seconds: 3), () {
  //     if (!mounted) return;

  //     Navigator.pushReplacement(
  //       context,
  //       MaterialPageRoute(
  //         builder: (context) =>  HomeScreen(),
  //       ),
  //     );
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // logo
            Image.asset('assets/Quizzer logo.png'),
            
            // Quizzer
            Text('Quizzer'),
            // hashtag
            Text('Challenge Your Mind. Test Your Knowledge.'),

          ],
        )
      ),
    );
  }
}