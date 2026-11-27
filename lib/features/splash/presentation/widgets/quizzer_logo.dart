import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quizer/core/theme/app_colors.dart';

class QuizzerLogo extends StatelessWidget {
  QuizzerLogo({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // alpha controls transparency
        color: Color(0xFFACEDF9).withAlpha(30),
        boxShadow: [
          // for glowing arround
          BoxShadow(
            color: Color(0xFFACEDF9).withValues(alpha: 0.45),
            blurRadius: 100.r,
            spreadRadius: 1.r,
            offset: Offset.zero,
          ),
        ],
        border: Border.all(color: AppColors.border, width: .2.w),
        borderRadius: BorderRadius.circular(24.r),
      ),
      width: 96.w,
      height: 96.h,
      child: Center(child: Image.asset('assets/imgs/Quizzer logo.png')),
    );
  }
}
