import 'package:e_commerce_app/core/styling/app_assets.dart';
import 'package:e_commerce_app/core/styling/app_colors.dart';
import 'package:e_commerce_app/core/styling/app_styles.dart';
import 'package:e_commerce_app/core/widgets/spacing_widgets.dart';
import 'package:e_commerce_app/features/cart/widgets/counter_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartItemWidget extends StatelessWidget {
  const CartItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.sp),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(12.sp),
        border: Border.all(color: Color(0xffE6E6E6), width: 0.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // الصورة
          ClipRRect(
            borderRadius: BorderRadius.circular(8.sp),
            child: Image.asset(
              AppAssets.tshirtImage,
              width: 90.w,
              height: 90.h,
              fit: BoxFit.cover,
            ),
          ),
          WidthSpace(12),
          // التفاصيل
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // العنوان + أيقونة الحذف
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        "Regular Fit Slogan",
                        style: AppStyles.black15BoldStyle,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        // امسحي المنتج من الكارت
                      },
                      child: Icon(
                        Icons.delete_outline,
                        color: Colors.red,
                        size: 22.sp,
                      ),
                    ),
                  ],
                ),
                HeightSpace(4),
                Text("Size L", style: AppStyles.grey12MediumStyle),
                HeightSpace(10),
                // السعر + عداد الكمية
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("\$ 1,190", style: AppStyles.black15BoldStyle),
                    Row(
                      children: [
                        CounterButtonWidget(
                          icon: Icons.remove,
                          onTap: () {
                            // نقصي العدد
                          },
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10.w),
                          child: Text("2", style: AppStyles.black15BoldStyle),
                        ),
                        CounterButtonWidget(
                          icon: Icons.add,
                          onTap: () {
                            // زودي العدد
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
