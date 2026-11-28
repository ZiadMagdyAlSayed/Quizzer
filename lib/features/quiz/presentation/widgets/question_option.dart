import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quizer/core/theme/app_colors.dart';

class QuestionOption extends StatelessWidget {
  // index and answer and is selected
  final int questionIndex;
  final bool isSelected;
  final String answer;
  // for being selected
  final VoidCallback? onTap;

  QuestionOption({
    required this.answer,
    required this.isSelected,
    required this.questionIndex,
    super.key,
    this.onTap
  });
  String _toLetter(int index) {
    if (index == 0) return 'A';
    if (index == 1) return 'B';
    if (index == 2) return 'C';
    if (index == 3) return 'D';
    return 'not valid';
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(24.r),
            child: Container(
              height: 62.h,
              decoration: BoxDecoration(
                color: colorScheme.surface,
                border: Border.all(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.border,
                  width: isSelected ? 2.w : .2.w,
                ),
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: Padding(
                padding: EdgeInsets.all(12.sp),
                child: Row(
                  children: [
                    // Letter
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFEEF2F8),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      alignment: Alignment.center,
                      width: 36.w,
                      height: 36.h,
                      child: Text(
                        _toLetter(questionIndex),
                        style: textTheme.headlineMedium!.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),

                    // Answer
                    Text(answer, style: textTheme.headlineMedium),
                  ],
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 12.h),
      ],
    );
  }
}