import 'package:flutter/material.dart';

class CheckBoxCategory extends StatefulWidget {
  final bool isChecked;
  final String text;

  const CheckBoxCategory({
    super.key,
    this.isChecked = false,
    required this.text,
  });

  @override
  State<CheckBoxCategory> createState() => _CheckBoxCategoryState();
}

class _CheckBoxCategoryState extends State<CheckBoxCategory> {
  late bool newValue;

  @override
  void initState() {
    super.initState();
    newValue = widget.isChecked;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16),
      child: Row(
        children: [
          Checkbox(
            value: widget.isChecked,
            activeColor: const Color(0xff710397),
            tristate: true,
            onChanged: (newBool) {
              setState(() => newValue = !newValue);
            },
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Text(widget.text),
          ),
        ],
      ),
    );
  }
}
