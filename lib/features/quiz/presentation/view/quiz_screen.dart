import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quizer/core/theme/app_colors.dart';
import 'package:quizer/core/widgets/main_button.dart';
import 'package:quizer/core/widgets/progress_slider.dart';
import 'package:quizer/features/quiz/data/question_model.dart';
import 'package:quizer/features/quiz/presentation/cubit/quiz_cubit.dart';
import 'package:quizer/features/quiz/presentation/cubit/quiz_state.dart';
import 'package:quizer/features/quiz/presentation/widgets/question_option.dart';
import 'package:quizer/features/result/presentation/result_screen.dart';

class QuizScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<QuizCubit, QuizState>(
      listener: (context, state) {
        if (state.status == QuizStatus.completed) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => ResultScreen()),
          );
        }
      },
      builder: (context, state) {
        if (state.category == null) {
          return const Scaffold(
            body: Center(child: Text('No category selected')),
          );
        }

        // getting the question
        final question = state.category!.questions[state.currentQuestionIndex];
        final cubit = context.read<QuizCubit>();

        final colorScheme = Theme.of(context).colorScheme;
        final textTheme = Theme.of(context).textTheme;

        bool isLast =
            state.currentQuestionIndex == state.category!.questions.length - 1;
        // cancels the quiz if user returns to home
        return PopScope(
          canPop: true,
          onPopInvokedWithResult: (didPop, result) {
            if (didPop) {
              context.read<QuizCubit>().cancelQuiz();
            }
          },
          child: Scaffold(
            appBar: AppBar(
              // title of category
              title: Text(state.category!.name, style: textTheme.headlineLarge),
              centerTitle: true,
              actions: [
                // timer
                Container(
                  decoration: BoxDecoration(
                    color: Color(0xFFEEF0FF),
                    borderRadius: BorderRadius.circular(5.r),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.timer, color: AppColors.primary),
                      Text(
                        '${state.remainingSeconds} sec',
                        style: TextStyle(color: AppColors.primary),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 20.w),
              ],
            ),
            body: Padding(
              padding: EdgeInsetsGeometry.all(20.sp),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // row of progress and percentage
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Question ${state.currentQuestionIndex + 1}'
                        ' of ${state.category!.questions.length}',
                        style: textTheme.headlineMedium!.copyWith(
                          color: Color(0xFF52627A),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '${(state.currentQuestionIndex + 1) / state.category!.questions.length * 100}%',
                        style: textTheme.headlineSmall!.copyWith(
                          color: Color(0xFF52627A),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  // progress slider
                  ProgressSlider(
                    currentQuestion: state.currentQuestionIndex + 1,
                    totalQuestions: state.category!.questions.length,
                  ),

                  SizedBox(height: 24.h),

                  // question number
                  Text(
                    'Question ${state.currentQuestionIndex + 1}',
                    style: textTheme.headlineSmall!.copyWith(
                      color: Color(0xFF52627A),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 24),

                  // the quesion
                  Text('${question.question}', style: textTheme.displaySmall),

                  SizedBox(height: 24.h),
                  // the 4 options
                  ...List.generate(question.options.length, (index) {
                    return QuestionOption(
                      questionIndex: index,
                      answer: question.options[index],
                      isSelected: state.selectedAnswerIndex == index,
                      // Connect the option to the Cubit
                      onTap: state.isAnswered
                          ? null
                          : () {
                              cubit.selectAnswer(index);
                            },
                    );
                  }),
                ],
              ),
            ),

            floatingActionButton: MainButton(
              text: isLast ? 'Finish Quiz' : 'Next Question',
              onPressed: () {
                cubit.submitAnswer();
              },
            ),
          ),
        );
      },
    );
  }
}
