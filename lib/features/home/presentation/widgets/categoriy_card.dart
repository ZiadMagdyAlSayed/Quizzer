import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quizer/core/theme/app_colors.dart';
import 'package:quizer/features/home/data/category_model.dart';

class CategoryCard extends StatelessWidget {
  // takes one category as a parameter
  final Category category;
  CategoryCard({required this.category , super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return GestureDetector(
      child: Container(
      
        width: 169.w,
        height: 158.h,
        decoration: BoxDecoration(
          color: colorScheme.surface,
          
          border: Border.all(color: AppColors.border, width: .2.w),
          borderRadius: BorderRadius.circular(24.r),
        ),
      
        child: Padding(
          padding:  EdgeInsets.all(16.sp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Row : Icon and arrow
              Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                      color: Color(0xFFD1F8FF),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  alignment: Alignment.center,
                  
                  child: Icon(
                    category.icon,
                    color: Color(0xFF055761),
                  ),
                ),
              // arrow
               Icon(Icons.arrow_forward_ios,color: Colors.grey,)
              ],
            ),
            SizedBox(height: 34.h,),
                
            // category name
            Text('${category.name}' , style: textTheme.headlineMedium!.copyWith(fontWeight: FontWeight.bold),),
            // number of quesions
            Text('${category.numberOfQuestions} Questions' , style: textTheme.headlineSmall!.copyWith(color: Colors.grey),)
          ],
          ),
        ),
      ),
      ///TODO : NAVIGATE TO Questions screen
      onTap: () {
        
      },
    );
  }
}
