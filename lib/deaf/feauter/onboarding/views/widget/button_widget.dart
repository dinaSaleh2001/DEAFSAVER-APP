import 'package:flutter/material.dart';
import 'package:grad/deaf/feauter/onboarding/data/models/text_model.dart';

// ignore: must_be_immutable
class ButtonWidget extends StatelessWidget {
  ButtonWidget({super.key, required this.but, this.onTap});

  final ButtonModel but;
  VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(top: 70),
        child: ElevatedButton(
          onPressed: () {
            but.onTap();
          },
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(but.buttonRadius)),
            ),
            backgroundColor: but.buttonColor,
            fixedSize: Size(but.widthButton, but.heightButton),
          ),
          child: Text(
            but.buttonText,
            style: TextStyle(
              color: Colors.white,
              fontSize: but.textFontSize,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
