import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grad/core/widget/custom_navbar.dart';
import 'package:grad/deaf/feauter/transformation/view/widget/appbar_section.dart';
import 'package:grad/deaf/feauter/transformation/view/widget/button_section.dart';

class TransformationViewBody extends StatelessWidget {
  const TransformationViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            const AppBarSection(),
            SizedBox(
              height: 16.h,
            ),
            const ButtonSection(),
            const SizedBox(
              height: 470,
            ),
          ],
        ),
        Positioned(
          bottom: 0,
          width: MediaQuery.of(context).size.width,
          child: const NavBar(),
        ),
      ],
    );
  }
}
