import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quizer/core/theme/app_colors.dart';

class QuestionOption extends StatelessWidget {
  // index and answer and is selected
  final int questionIndex;
  final bool isSelected;
  final String answer;

  QuestionOption({
    required this.answer,
    required this.isSelected,
    required this.questionIndex,
    super.key,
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

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border.all(
          color: isSelected ? AppColors.primary : AppColors.border,
          width: isSelected ? 2.w : .2.w,
        ),
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Padding(
        padding: EdgeInsetsGeometry.all(12.sp),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // letter
            Container(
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
            // answer
            Text(_toLetter(questionIndex), style: textTheme.headlineMedium),
          ],
        ),
      ),
    );
  }
}
