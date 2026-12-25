// ignore_for_file: use_full_hex_values_for_flutter_colors

import 'package:flutter/material.dart';
import 'package:grad/core/utils/text_style.dart';

class CustomText extends StatelessWidget {
  const CustomText({super.key, this.text1, this.text2, this.onTap});
  final String? text1;
  final String? text2;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.8,
      height: MediaQuery.of(context).size.height * 0.08,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text1!,
            style: styles.textStyle16.copyWith(
              color: const Color(0xff00000080).withOpacity(0.5),
            ),
          ),
          TextButton(
              onPressed: onTap,
              child: Text(
                text2!,
                style: styles.textStyle16.copyWith(
                  color: const Color(0xff00000080).withOpacity(0.9),
                  decoration: TextDecoration.underline,
                  decorationThickness: 2,
                ),
              )),
        ],
      ),
    );
  }
}
