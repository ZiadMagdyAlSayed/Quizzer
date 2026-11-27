import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quizer/core/theme/app_colors.dart';
import 'package:quizer/features/home/data/category_model.dart';
import 'package:quizer/features/home/presentation/widgets/categoriy_card.dart';
import 'package:quizer/features/home/presentation/widgets/home_logo.dart';
import 'package:quizer/features/quiz/presentation/cubit/quiz_cubit.dart';
import 'package:quizer/features/quiz/presentation/view/quiz_screen.dart';

class HomeScreen extends StatelessWidget {
  List<Category> categories;
  HomeScreen({required this.categories, super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,

      body: Padding(
        padding: EdgeInsets.all(10.sp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // first row : hello , ready and logo
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // column of 2 texts
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello, Dear!',
                      style: textTheme.displayMedium!.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 7.h),
                    Text(
                      'Ready to test your knowledge?',
                      style: textTheme.headlineSmall!.copyWith(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                // logo
                HomeLogo(),
              ],
            ),

            SizedBox(height: 16.h),

            // Choose Your Category
            Text('Choose Your Category'),
            // grid view of Categories
            Expanded(
              child: GridView.builder(
                itemCount: categories.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 7.w,
                  mainAxisSpacing: 15.h,
                ),
                itemBuilder: (context, index) {
                  return CategoryCard(
                    category: categories[index],
                    onTap: () {
                      // staring selected quiz
                      context.read<QuizCubit>().startQuiz(categories[index]);

                      // Navigate to QuizScreen
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => QuizScreen(),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
