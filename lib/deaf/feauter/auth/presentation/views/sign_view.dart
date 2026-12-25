// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:grad/deaf/feauter/auth/presentation/views/widget/sign_view_body.dart';

class SignView extends StatelessWidget {
  const SignView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage('assets/images/Sign.jfif'),
              ),
            ),
            child: SignViewBody()));
  }
}
