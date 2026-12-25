import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/core/utils/text_style.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar(
      {super.key,
      required this.text,
      this.colorIcon,
      required this.colorText,
      this.sizefont});
  final String text;
  final Color? colorIcon;
  final Color colorText;
  final double? sizefont;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 10,
        right: 10,
        top: 17,
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              final canPop = GoRouter.of(context).canPop();
              if (canPop) {
                GoRouter.of(context).pop();
              }
            },
            icon: Icon(
              Icons.arrow_circle_left_outlined,
              size: 50,
              color: colorIcon,
            ),
          ),
          SizedBox(
            width: 30.w,
          ),
          Center(
            child: Text(
              text,
              style: styles.textStyle32.copyWith(
                color: colorText,
                fontSize: sizefont,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
