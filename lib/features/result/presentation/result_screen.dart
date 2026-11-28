import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quizer/core/widgets/main_button.dart';
import 'package:quizer/features/home/data/categories.dart';
import 'package:quizer/features/home/presentation/home_screen.dart';
import 'package:quizer/features/home/presentation/main_screen.dart';
import 'package:quizer/features/result/presentation/widgets/score_card.dart';

class ResultScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        // crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // kaas image
          Center(
            child: Image.asset(
              'assets/imgs/Trophy cup celebrating quiz completion.png',
            ),
          ),

          SizedBox(height: 12.h),

          Text('Quiz Completed!', style: textTheme.displayMedium),

          SizedBox(height: 24.h),

          ScoreCard(),
        ],
      ),
      floatingActionButton: MainButton(
        text: 'Back to home',
        onPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => MainScreen(),
            ),
          );
        },
      ),
    );
  }
}
