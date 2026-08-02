import 'package:e_commerce_app/core/styling/app_colors.dart';
import 'package:e_commerce_app/core/styling/app_styles.dart';
import 'package:e_commerce_app/core/widgets/spacing_widgets.dart';
import 'package:e_commerce_app/features/address/widgets/address_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddressScreen extends StatelessWidget {
  const AddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        title: Text(
          "Address",
          style: AppStyles.black15BoldStyle.copyWith(fontSize: 20),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeightSpace(18),
            Divider(),
            HeightSpace(18),
            Text("Saved Address", style: AppStyles.black15BoldStyle),
            HeightSpace(14),
            AddressItemWidget(
              title: "Home",
              address: "925 S Chugach St #APT 10, Alas...",
            ),
            HeightSpace(12),
            AddressItemWidget(
              title: "Office",
              address: "2438 6th Ave, Ketchikan, Alaska 99901, USA",
            ),
            HeightSpace(12),
            AddressItemWidget(
              title: "Apartment",
              address: "2551 Vista Dr #B301, Juneau, Alaska 99801, USA",
            ),
            HeightSpace(12),
            AddressItemWidget(
              title: "Parent’s House",
              address: "4821 Ridge Top Cir, Anchorage, Alaska 99508, USA",
            ),
          ],
        ),
      ),
    );
  }
}
