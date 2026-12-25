import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grad/constant.dart';
import 'package:grad/core/utils/text_style.dart';

class CustomButtonWidget extends StatelessWidget {
  const CustomButtonWidget({
    super.key,
    this.onTap,
    this.text,
    this.icon,
  });

  final VoidCallback? onTap;
  final String? text;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        backgroundColor: kPrimaryColor,
        fixedSize: Size(154.w, 52.h),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          icon!,
          Text(
            text!,
            style: styles.textStyle20.copyWith(
              fontWeight: FontWeight.w500,
              color: KWhiteColor,
            ),
          ),
        ],
      ),
    );
  }
}
