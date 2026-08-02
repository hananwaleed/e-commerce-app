import 'package:e_commerce_app/core/routing/app_routes.dart';
import 'package:e_commerce_app/core/styling/app_colors.dart';
import 'package:e_commerce_app/core/styling/app_styles.dart';
import 'package:e_commerce_app/core/widgets/custom_text_field.dart';
import 'package:e_commerce_app/core/widgets/spacing_widgets.dart';
import 'package:e_commerce_app/features/home_screen/widgets/category_item.dart';
import 'package:e_commerce_app/features/home_screen/widgets/product_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeightSpace(59),
            Text("Discover", style: AppStyles.primaryHeadLinesStyle.copyWith()),
            HeightSpace(16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextField(
                  width: 270.w,
                  hintText: "Search for clothes...,",
                ),
                WidthSpace(8),
                Container(
                  width: 61.w,
                  height: 61.h,
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(10.sp),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.search,
                      color: AppColors.whiteColor,
                      size: 24,
                    ),
                  ),
                ),
              ],
            ),
            HeightSpace(10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  CategoryItem(title: "All"),
                  CategoryItem(title: "Tshirts"),
                  CategoryItem(title: "Shoes"),
                  CategoryItem(title: "Jeans"),
                  CategoryItem(title: "Tshirts"),
                ],
              ),
            ),
            HeightSpace(24),
            Expanded(
              child: GridView(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16.sp,
                  crossAxisSpacing: 16.sp,
                  childAspectRatio: 0.7,
                ),
                children: [
                  ProductItemWidget(
                    title: 'Shoes',
                    price: '\$1,190',
                    onTap: () {
                      GoRouter.of(context).pushNamed(AppRoutes.productScreen);
                    },
                  ),
                  ProductItemWidget(
                    title: 'Fit Polo T Shirt',
                    price: '\$ 1,100 ',
                    onTap: () {
                      GoRouter.of(context).pushNamed(AppRoutes.productScreen);
                    },
                  ),
                  ProductItemWidget(
                    title: 'Shoes',
                    price: '\$ 1,690',
                    onTap: () {
                      GoRouter.of(context).pushNamed(AppRoutes.productScreen);
                    },
                  ),
                  ProductItemWidget(
                    title: 'Regular Fit V-Neck',
                    price: '\$ 1,290',
                    onTap: () {
                      GoRouter.of(context).pushNamed(AppRoutes.productScreen);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
