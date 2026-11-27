import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quizer/core/theme/app_colors.dart';

class ProgressSlider extends StatelessWidget {
  final int currentQuestion;
  final int totalQuestions; 

  final double height;

  const ProgressSlider({
    super.key,
    required this.currentQuestion,
    required this.totalQuestions,
    this.height = 8,
  });

  @override
  Widget build(BuildContext context) {
    final double progress = totalQuestions <= 0
        ? 0.0
        : (currentQuestion / totalQuestions).clamp(0.0, 1.0);

    return LayoutBuilder(
      builder: (context, constraints) {
        final double fillWidth = constraints.maxWidth * progress;

        return Stack(
          children: [
            // Muted full-width track
            Container(
              width: constraints.maxWidth,
              height: height.h,
              decoration: BoxDecoration(
                color: AppColors.disabled,
                borderRadius: BorderRadius.circular(height / 2),
              ),
            ),
            // Active colored progress bar
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              width: fillWidth,
              height: height,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(height / 2),
              ),
            ),
          ],
        );
      },
    );
  }
}