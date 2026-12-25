import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grad/constant.dart';
import 'package:grad/core/utils/text_style.dart';

class IdentitySection extends StatelessWidget {
  const IdentitySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            //  conditn(),
            /* Text(

              'Hi, $firstname',
              style: styles.textStyle24,
            ),*/
            Text(
              'Hi,',
              style: styles.textStyle20,
            ),
            SizedBox(
              width: 10.w,
            ),
            Image.asset(
              'assets/images/handwaving-ukq.png',
              width: 26.3.w,
              height: 26.99.h,
            ),
          ],
        ),
      ],
    );
  }

  String conditn() {
    if (firstname == 'null') {
      return 'Hi, $name';
    } else {
      'Hi, $firstname';
    }
    return '';
  }
}
