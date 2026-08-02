import 'package:e_commerce_app/core/routing/app_routes.dart';
import 'package:e_commerce_app/core/styling/app_assets.dart';
import 'package:e_commerce_app/core/styling/app_colors.dart';
import 'package:e_commerce_app/core/styling/app_styles.dart';
import 'package:e_commerce_app/core/widgets/spacing_widgets.dart';
import 'package:e_commerce_app/features/account/widgets/acccount_item_widget.dart';
import 'package:e_commerce_app/features/account/widgets/logout_buttom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        title: Text(
          "Account",
          style: AppStyles.black15BoldStyle.copyWith(fontSize: 20),
        ),
        centerTitle: true,
        leading: Container(),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            HeightSpace(20),
            AcccountItemWidget(
              title: "My Orders",
              iconPath: AppAssets.box,
              onTap: () {},
            ),
            HeightSpace(24),
            Divider(),
            HeightSpace(24),
            AcccountItemWidget(
              title: "My Details",
              iconPath: AppAssets.details,
              onTap: () {},
            ),
            HeightSpace(24),
            Divider(),
            HeightSpace(24),
            AcccountItemWidget(
              title: "Address Book",
              iconPath: AppAssets.address,
              onTap: () {
                GoRouter.of(context).pushNamed(AppRoutes.addressScreen);
              },
            ),
            HeightSpace(24),
            Divider(),
            HeightSpace(24),
            AcccountItemWidget(
              title: "FAQs",
              iconPath: AppAssets.question,
              onTap: () {},
            ),
            HeightSpace(24),
            Divider(),
            HeightSpace(24),
            AcccountItemWidget(
              title: "Help Center",
              iconPath: AppAssets.help,
              onTap: () {},
            ),
            HeightSpace(200),
            Row(
              children: [
                Icon(Icons.logout, color: Colors.red, size: 20.sp),
                WidthSpace(16),
                InkWell(
                  onTap: () {
                    LogoutBottomSheet.show(context, onConfirm: () {});
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    child: Row(
                      children: [
                        // Icon(Icons.logout, color: Colors.red, size: 20.sp),
                        WidthSpace(10),
                        Text(
                          "Logout",
                          style: AppStyles.black16w500Style.copyWith(
                            color: Colors.red,
                            fontSize: 20.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
