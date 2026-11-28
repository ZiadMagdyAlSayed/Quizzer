import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quizer/core/theme/app_colors.dart';
import 'package:quizer/features/quiz/presentation/cubit/quiz_cubit.dart';
import 'package:quizer/features/quiz/presentation/cubit/quiz_state.dart';
import 'package:quizer/features/result/presentation/widgets/circular_progress.dart';

class ScoreCard extends StatelessWidget {
  const ScoreCard({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return BlocBuilder<QuizCubit, QuizState>(
      builder: (context, state) {
        final result = state.lastResult;

        if (result == null) {
          return  Center(
            child: Text('No quiz result available' , style: TextStyle(color: Colors.grey , fontSize: 24.sp),),
          );
        }

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 5.h),
          child: Container(
            height: 335,
            width: 350,
            decoration: BoxDecoration(
              color: colorScheme.surface,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgress(
                  percentage: result.percentage,
                ),

                SizedBox(height: 16.h),

                Text(
                  '${result.correctAnswers} / ${result.totalQuestions}',
                  style: textTheme.displaySmall,
                ),

                SizedBox(height: 16),
                const Divider(
                  thickness: .5,
                  indent: 0,
                  color: Colors.grey,
                  height: 25, // total vertical space including top/bottom margins
                ),
                // row with correct , incorrect , total columns
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        Text(
                          '${result.correctAnswers}',
                          style: textTheme.headlineLarge!.copyWith(
                            color: Color(0xFF14532D),
                          ),
                        ),

                        Text(
                          'Correct',
                          style: textTheme.headlineMedium!.copyWith(
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  
                    Column(
                      children: [
                        Text(
                          '${result.incorrectAnswers}',
                          style: textTheme.headlineLarge!.copyWith(
                            color: Colors.red,
                          ),
                        ),
                        Text(
                          'Incorrect',
                          style: textTheme.headlineMedium!.copyWith(
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),

                    Column(
                      children: [
                        Text(
                          '${result.totalQuestions}',
                          style: textTheme.headlineLarge,
                        ),
                        Text(
                          'Total',
                          style: textTheme.headlineMedium!.copyWith(
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    )
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}