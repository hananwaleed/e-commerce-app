import 'package:e_commerce_app/core/styling/app_styles.dart';
import 'package:flutter/material.dart';

class TitlePriceWidget extends StatelessWidget {
  const TitlePriceWidget({
    super.key,
    required this.title,
    required this.price,
  });
  final String title;
  final String price;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppStyles.grey12MediumStyle.copyWith(fontSize: 16)),
        Text(price, style: AppStyles.black15BoldStyle),
      ],
    );
  }
}
