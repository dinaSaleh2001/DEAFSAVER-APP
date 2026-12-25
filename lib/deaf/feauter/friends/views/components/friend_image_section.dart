import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FriendImageSection extends StatelessWidget {
  const FriendImageSection({super.key, required this.imageUrl});

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    if (imageUrl.isNotEmpty) {
      return ClipOval(
        child: Image.network(
          imageUrl,
          width: 50.r,
          height: 50.r,
        ),
      );
    } else {
      return ClipOval(
        child: Image.asset(
          "assets/images/login.jpg",
          width: 50.r,
          height: 50.r,
        ),
      );
    }
  }
}
