import 'package:flutter/material.dart';

class TextModel {
  final String textOne;
  final String textTwo;
  TextModel({
    required this.textOne,
    required this.textTwo,
  });
}

class ButtonModel {
  VoidCallback onTap;
  double buttonRadius;
  String buttonText;
  double textFontSize;
  Color buttonColor;
  double heightButton;
  double widthButton;
  ButtonModel({
    required this.onTap,
    required this.buttonRadius,
    required this.buttonText,
    required this.buttonColor,
    required this.textFontSize,
    required this.heightButton,
    required this.widthButton,
  });
}
