import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quizer/core/widgets/main_button.dart';
import 'package:quizer/features/home/data/categories.dart';
import 'package:quizer/features/home/presentation/home_screen.dart';
import 'package:quizer/features/result/presentation/widgets/score_card.dart';

class LastScoreScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
   
    return Scaffold(
      body: Center(
        child: ScoreCard(),
      )
    );
  }
}
