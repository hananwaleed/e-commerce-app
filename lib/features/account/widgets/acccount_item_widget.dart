import 'package:e_commerce_app/core/styling/app_colors.dart';
import 'package:e_commerce_app/core/styling/app_styles.dart';
import 'package:e_commerce_app/core/widgets/spacing_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AcccountItemWidget extends StatelessWidget {
  const AcccountItemWidget({
    super.key,
    required this.title,
    required this.iconPath,
    required this.onTap,
  });
  final String title;
  final String iconPath;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset(iconPath, width: 25.sp, height: 25.sp),
              WidthSpace(16),
              Text(title, style: AppStyles.black16w500Style),
            ],
          ),
          Icon(Icons.arrow_forward, size: 20.sp, color: AppColors.greyColor),
        ],
      ),
    );
  }
}
