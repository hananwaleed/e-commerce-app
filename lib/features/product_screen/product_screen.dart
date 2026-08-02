import 'package:e_commerce_app/core/routing/app_routes.dart';
import 'package:e_commerce_app/core/styling/app_assets.dart';
import 'package:e_commerce_app/core/styling/app_colors.dart';
import 'package:e_commerce_app/core/styling/app_styles.dart';
import 'package:e_commerce_app/core/widgets/primary_button_widget.dart';
import 'package:e_commerce_app/core/widgets/spacing_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        title: Text("Details", style: AppStyles.black15BoldStyle.copyWith(fontSize: 20),),
        centerTitle: true,
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HeightSpace(20),

              Container(
                width: 341.w,
                height: 368.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10.r),
                  child: Image.asset(AppAssets.shoesImage, fit: BoxFit.cover),
                ),
              ),

              HeightSpace(12),

              Text(
                "Fit Polo T Shirt",
                style: AppStyles.black15BoldStyle.copyWith(fontSize: 24.sp),
              ),

              HeightSpace(13),

              Row(
                children: [
                  Icon(Icons.star, color: Colors.amber, size: 18.sp),
                  const WidthSpace(4),
                  Text(
                    "4.0/5",
                    style: AppStyles.black15BoldStyle.copyWith(
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  const WidthSpace(2),
                  Text(
                    "(45 reviews)",
                    style: AppStyles.grey12MediumStyle.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 15.sp,
                    ),
                  ),
                ],
              ),

              HeightSpace(13),

              SizedBox(
                width: 341.w,
                child: Text(
                  "Blue T Shirt. Good for all men and suitable for everyday wear. Blue T Shirt. Good for all men and suitable for everyday wear.",
                  style: AppStyles.grey12MediumStyle.copyWith(
                    fontWeight: FontWeight.normal,
                    fontSize: 16.sp,
                  ),
                ),
              ),

              HeightSpace(100),
            ],
          ),
        ),
      ),

      bottomNavigationBar: Container(
        color: AppColors.whiteColor,
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Divider(),

              HeightSpace(10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Price",
                        style: AppStyles.grey12MediumStyle.copyWith(
                          fontSize: 16.sp,
                        ),
                      ),
                      HeightSpace(4),
                      Text(
                        '\$ 1,100',
                        style: AppStyles.black15BoldStyle.copyWith(
                          fontSize: 20.sp,
                        ),
                      ),
                    ],
                  ),
                  WidthSpace(16),
                  PrimaryButtonWidget(
                    buttonText: "Add to Cart",
                    width: MediaQuery.of(context).size.width * 0.5,
                    onPress: () {
                      GoRouter.of(context).pushNamed(AppRoutes.cartScreen);
                      print("Button pressed");
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
