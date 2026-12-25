import 'package:flutter/material.dart';

class CategoryItem2 extends StatelessWidget {
  final String text1;
  final String text2;

  const CategoryItem2({super.key, required this.text1, required this.text2});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16),
      child: SizedBox(
        height: 44,
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              text1,
              style: const TextStyle(color: Colors.grey),
            ),
            Text(text2),
          ],
        ),
      ),
    );
  }
}
