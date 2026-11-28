
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quizer/core/theme/app_colors.dart';

class CircularProgress extends StatelessWidget {
  final double percentage;

  const CircularProgress({
    required this.percentage,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 140.w,
      height: 140.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background circle
          SizedBox(
            width: 350.w,
            height: 350.h,
            child: CircularProgressIndicator(
              value: 1,
              strokeWidth: 11.w,
              backgroundColor: Colors.transparent,
              valueColor: const AlwaysStoppedAnimation(
                Colors.grey,
              ),
            ),
          ),

          // Progress circle
          SizedBox(
            width: 350.w,
            height: 350.h,
            child: CircularProgressIndicator(
              value: (percentage / 100).clamp(0.0, 1.0),
              strokeWidth: 11.w,
              strokeCap: StrokeCap.round,
              backgroundColor: Colors.transparent,
              valueColor: const AlwaysStoppedAnimation(
                AppColors.primary,
              ),
            ),
          ),

          // Percentage in the center
          Padding(
            padding: EdgeInsets.all(24.sp),
            child: Column(
              children: [
                SizedBox(height: 15.h,),
                Text(
                  '${percentage.toStringAsFixed(0)}%',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                ),
                Text('Score')
              ],
            ),
          ),
        ],
      ),
    );
  }
}