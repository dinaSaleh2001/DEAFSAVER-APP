import 'package:flutter/material.dart';
import 'package:grad/deaf/feauter/auth/presentation/views/widget/login_view_body.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage(
                'assets/images/Sign.jfif',
              ),
            ),
          ),
          child: const LoginViewBody()),
    );
  }
}
