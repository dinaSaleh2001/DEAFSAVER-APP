import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class IdentfyVoltneerSection extends StatelessWidget {
  const IdentfyVoltneerSection({super.key});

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
            const IdentfyVoltneerSection(),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.01,
            ),
            Image.asset(
              'assets/images/handwaving-ukq.png',
              width: 26.3.w,
              height: 26.99.h,
            ),
          ],
        ),
        const CircleAvatar(
          radius: 30,
          backgroundImage: AssetImage(
            'assets/images/ellipse-3-bg-8tD.png',
          ),
        )
      ],
    );
  }
}
