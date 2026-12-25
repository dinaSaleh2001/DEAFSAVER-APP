import 'package:flutter/material.dart';

class CategoryItem extends StatelessWidget {
  final String label;
  final TextEditingController? textEditingController;

  const CategoryItem({
    super.key,
    required this.label,
    this.textEditingController,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: textEditingController,
      decoration: InputDecoration(
        contentPadding:
            const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
        labelText: label,
        suffixIcon: const Icon(
          Icons.edit_square,
          color: Color(0xff710397),
        ),
        // border: OutlineInputBorder(
        //     borderRadius: BorderRadius.all(Radius.circular(60))),
        hintText: label,
      ),
    );
  }
}
