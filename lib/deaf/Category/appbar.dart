import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppBarItem extends StatelessWidget {
  const AppBarItem(
      {super.key, required this.colorIcon, this.onTap, this.onPressed});
  final Color? colorIcon;
  final void Function()? onTap;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 10,
        right: 10,
        top: 17,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: onPressed,
            // GoRouter.of(context).pop();

            icon: Icon(
              Icons.arrow_circle_left_outlined,
              size: 50,
              color: colorIcon,
            ),
          ),
          SizedBox(
            width: 30.w,
          ),
          InkWell(
            onTap: onTap,
            child: const CircleAvatar(
              backgroundImage: AssetImage(''),
              radius: 30,
            ),
          ),
        ],
      ),
    );
  }
}
