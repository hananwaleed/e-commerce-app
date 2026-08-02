import 'package:e_commerce_app/core/styling/app_colors.dart';
import 'package:e_commerce_app/core/styling/app_styles.dart';
import 'package:e_commerce_app/core/widgets/primary_button_widget.dart';
import 'package:e_commerce_app/core/widgets/spacing_widgets.dart';
import 'package:e_commerce_app/features/cart/widgets/cart_item_widget.dart';
import 'package:e_commerce_app/features/cart/widgets/title_price_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        title: Text("My Cart", style: AppStyles.black15BoldStyle.copyWith(fontSize: 20),),
        centerTitle: true,
        leading: Container(),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeightSpace(20),
            CartItemWidget(),
            HeightSpace(14),
            CartItemWidget(),
            HeightSpace(145),
            TitlePriceWidget(title: "Sub-total", price: '\$ 5,870'),
            HeightSpace(16),
            TitlePriceWidget(title: "VAT (%)", price: '\$ 0.00'),
            HeightSpace(16),
            TitlePriceWidget(title: "Shipping fee", price: '\$ 80'),
            HeightSpace(16),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total",
                  style: AppStyles.primaryHeadLinesStyle.copyWith(fontSize: 16),
                ),
                Text('\$ 5,950', style: AppStyles.black15BoldStyle),
              ],
            ),
            HeightSpace(50),
            PrimaryButtonWidget(
              height: 54.h,
              buttonText: "Go To Checkout",
              onPress: () {
                print("Button pressed");
              },
            ),
          ],
        ),
      ),
    );
  }
}
