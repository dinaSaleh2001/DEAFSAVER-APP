import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grad/constant.dart';
import 'package:grad/core/utils/text_style.dart';
import 'package:grad/core/widget/custom_appBar.dart';

class AppBarSection extends StatelessWidget {
  const AppBarSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBar(
          sizefont: 28.sp,
          text: 'Transformation',
          colorIcon: KPrubleColor,
          colorText: kPrimaryColor,
        ),
        Padding(
          padding: const EdgeInsets.only(
            left: 50,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Text to Speach',
                style: styles.textStyle20.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Icon(Icons.autorenew),
            ],
          ),
        ),
      ],
    );
  }
}
