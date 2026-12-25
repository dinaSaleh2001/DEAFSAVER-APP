// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:grad/constant.dart';
import 'package:grad/core/utils/text_style.dart';

class CustomTextFildItem extends StatelessWidget {
  CustomTextFildItem({
    super.key,
    required this.title,
    required this.hintText,
    this.obscureText = false,
    this.suffixicon,
    required this.prefixicon,
    required this.keyboardType,
    this.controller,
    required this.validator,
    this.onSaved,
    this.onChange,
  });
  final String title;
  final String hintText;
  final bool obscureText;
  final IconButton? suffixicon;
  final Icon? prefixicon;
  final TextInputType? keyboardType;
  void Function(String?)? onSaved;
  void Function(String?)? onChange;
  final String? Function(String?)? validator;

  TextEditingController? controller;
  var formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 20,
        right: 49,
        left: 49,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: const Color(0xff000000).withOpacity(0.25),
              blurRadius: 4,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: styles.textStyle16.copyWith(
                  fontWeight: FontWeight.w600,
                  color: kPrimaryColor,
                ),
              ),
              TextFormField(
                onChanged: onChange,
                controller: controller,
                onSaved: onSaved,
                validator: validator,
                keyboardType: keyboardType,
                obscureText: obscureText,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  label: Text(hintText),
                  hintStyle: styles.textStyle16.copyWith(
                    fontWeight: FontWeight.w400,
                    color: Colors.black.withOpacity(0.5),
                  ),
                  prefixIcon: prefixicon,
                  suffixIcon: suffixicon,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
