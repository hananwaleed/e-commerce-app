import 'package:e_commerce_app/core/styling/app_colors.dart';
import 'package:e_commerce_app/core/styling/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({super.key, required this.title,});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(start: 8.w),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 7.h),

        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          border: Border.all(color: Color(0xffE6E6E6), width: 1),
          borderRadius: BorderRadius.circular(10.sp),
        ),
        child: Text(title, style: AppStyles.black15BoldStyle),
      ),
    );
  }
}
