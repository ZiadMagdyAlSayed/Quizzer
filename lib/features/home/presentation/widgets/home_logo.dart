import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quizer/core/theme/app_colors.dart';

class HomeLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(

        boxShadow: [
      
      // for glowing arround
      BoxShadow(
          color: Colors.black12,
          blurRadius: 100.r,
          spreadRadius: 1.r,
          offset: Offset.zero,
        ),
      ],
        border: Border.all(color: AppColors.border , width: .2.w),
        borderRadius: BorderRadius.circular(24.r)
      ),
      width: 96.w,
      height: 96.h,
      child: Center(child: Image.asset('assets/imgs/Educational book and graduation cap illustration.png')),
    );
  }
}
