// ignore_for_file: must_be_immutable, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grad/constant.dart';
import 'package:grad/core/utils/text_style.dart';

class CustomCard extends StatelessWidget {
  CustomCard({
    super.key,
    required this.title,
    required this.text1,
    required this.text2,
    required this.subTitle,
    this.icons,
    required this.color,
    required this.onTap,
  });

  String? title;
  String? subTitle;
  String? icons;
  Color? color;
  String? text1;
  String? text2;
  void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(
          top: 15,
        ),
        child: Container(
          width: MediaQuery.of(context).size.width,
          padding: EdgeInsets.only(
            top: 20,
            bottom: 10,
            left: 54,
            right: 10,
          ),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                //  margin: EdgeInsets.fromLTRB(0, 0, 130, 0),
                //  padding: EdgeInsets.fromLTRB(3, 3, 3, 3),
                padding: EdgeInsets.only(left: 10),
                width: 154.w,
                height: 30.h,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    // fit: BoxFit.cover,
                    image: AssetImage(
                      'assets/images/rectangle-86-did.png',
                    ),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      margin: EdgeInsets.fromLTRB(0, 0, 27, 0),
                      // padding: EdgeInsets.fromLTRB(5, 2, 5, 2),

                      width: 53.w,
                      height: 24.h,
                      // height: double.infinity,
                      decoration: BoxDecoration(
                        color: Color(0xff9a84c5),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Center(
                        child: Text(
                          text1!,
                          style: styles.textStylefeature,
                        ),
                      ),
                    ),
                    Container(
                      // padding: EdgeInsets.only(left: 0),
                      width: 55.w,
                      height: 24.h,
                      // height: double.infinity,
                      decoration: BoxDecoration(
                        color: Color(0xffd9cbf0),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Center(
                        child: Text(
                          text2!,
                          style: styles.textStylefeature,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              /////
              Text(
                title!,
                style: styles.textStyle24,
              ),
              Text(
                subTitle!,
                maxLines: 2,
                style: styles.textStyle20.copyWith(
                  color: kPrimaryColor.withOpacity(0.5),
                  fontFamily: 'Poppins',
                ),
              ),
              SizedBox(
                height: 9.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Image.asset(
                    icons!,
                    width: 40.w,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
