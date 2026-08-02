import 'package:e_commerce_app/core/styling/app_assets.dart';
import 'package:e_commerce_app/core/styling/app_colors.dart';
import 'package:e_commerce_app/core/styling/app_styles.dart';
import 'package:e_commerce_app/core/widgets/spacing_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductItemWidget extends StatelessWidget {
  const ProductItemWidget({
    super.key,
    required this.title,
    required this.price,
    this.onTap,
  });
  final String title;
  final String price;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
          color: AppColors.whiteColor,
          border: Border.all(color: Color(0xffE6E6E6), width: 0.5),
          borderRadius: BorderRadius.circular(10.sp),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.sp),
              child: Image.asset(
                AppAssets.tshirtImage,
                width: 161.w,
                height: 174.h,
              ),
            ),
            HeightSpace(8),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: Text(title, style: AppStyles.black15BoldStyle),
            ),
            HeightSpace(3),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: Text(
                price,
                style: AppStyles.grey12MediumStyle.copyWith(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
