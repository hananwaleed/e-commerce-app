import 'package:e_commerce_app/core/styling/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CounterButtonWidget extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;

  const CounterButtonWidget({
    super.key,
    required this.icon,
    required this.onTap,
  });

  @override
  State<CounterButtonWidget> createState() => _CounterButtonWidgetState();
}

class _CounterButtonWidgetState extends State<CounterButtonWidget> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Container(
        width: 26.w,
        height: 26.h,
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xffE0E0E0)),
          borderRadius: BorderRadius.circular(6.sp),
        ),
        child: Icon(widget.icon, size: 16.sp, color: AppColors.blackColor),
      ),
    );
  }
}