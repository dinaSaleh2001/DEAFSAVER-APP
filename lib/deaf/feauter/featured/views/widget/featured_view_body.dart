import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grad/core/widget/custom_navbar.dart';
import 'package:grad/deaf/feauter/featured/views/widget/custom_card_item.dart';
import 'package:grad/deaf/feauter/featured/views/widget/custom_search_textfild.dart';
import 'package:grad/deaf/feauter/featured/views/widget/identity_section.dart';

class FeaturedViewBody extends StatelessWidget {
  const FeaturedViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 17,
            vertical: 13,
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const CustomSearchTextFild(),
                SizedBox(
                  //height: 10,
                  height: 17.h,
                ),
                const IdentitySection(),
                const CustomCardsItem(),
              ],
            ),
          ),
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
