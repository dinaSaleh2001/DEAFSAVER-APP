// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grad/constant.dart';

class CustomSearchTextFild extends StatelessWidget {
  const CustomSearchTextFild({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      style: TextStyle(height: 0.9.h),
      decoration: InputDecoration(
          fillColor: Color(0xffD9D9D9),
          filled: true,
          enabledBorder: buildOutlineInputBorder(),
          focusedBorder: buildOutlineInputBorder(),
          hintText: 'Search',
          prefixIcon: IconButton(
            color: kPrimaryColor,
            onPressed: () {},
            icon: const Icon(
              Icons.search,
              size: 30,
            ),
          )),
    );
  }

  OutlineInputBorder buildOutlineInputBorder() {
    return OutlineInputBorder(
      borderSide: const BorderSide(
        color: kPrimaryColor,
      ),
      borderRadius: BorderRadius.circular(50),
    );
  }
}
