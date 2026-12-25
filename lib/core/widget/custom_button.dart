import 'package:flutter/material.dart';
import 'package:grad/core/utils/text_style.dart';

class CustomButton extends StatefulWidget {
  const CustomButton(
      {super.key, this.borderRadius, this.onPressed, required this.text});
  final BorderRadius? borderRadius;
  final void Function()? onPressed;
  final String text;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.08,
        width: MediaQuery.of(context).size.width * 0.8,
        child: TextButton(
          onPressed: widget.onPressed,
          style: TextButton.styleFrom(
              backgroundColor: const Color(0xff0E0338),
              shape: RoundedRectangleBorder(
                borderRadius: widget.borderRadius ?? BorderRadius.circular(16),
              )),
          child: Text(
            widget.text,
            style: styles.textStyle16,
          ),
        ),
      ),
    );
  }
}
