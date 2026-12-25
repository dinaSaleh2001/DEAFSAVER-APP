import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/constant.dart';
import 'package:grad/deaf/feauter/transformation/view/widget/custom_button_widget.dart';

class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        CustomButtonWidget(
          onTap: () {
            GoRouter.of(context).push('/speechtotext');
          },
          text: 'Record',
          icon: const CircleAvatar(
            backgroundColor: Colors.white,
            radius: 12,
            child: Icon(
              Icons.circle_rounded,
              color: KPrubleColor,
            ),
          ),
        ),
        CustomButtonWidget(
          onTap: () {
            GoRouter.of(context).push('/texttospeech');
          },
          text: 'text',
          icon: Icon(
            Icons.open_in_new,
            color: KWhiteColor,
            size: 25.sp,
          ),
        ),
      ],
    );
  }
}
