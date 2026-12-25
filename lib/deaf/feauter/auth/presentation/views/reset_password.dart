import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grad/constant.dart';
import 'package:grad/core/utils/text_style.dart';
import 'package:grad/core/widget/custom_appBar.dart';
import 'package:grad/deaf/feauter/auth/presentation/manger/authcubit/auth_cubit.dart';
import 'package:grad/deaf/feauter/auth/presentation/views/widget/reset_password_btn.dart';

class ResetPasswordView extends StatefulWidget {
  static const path = "/reset_password_view";

  const ResetPasswordView({super.key});

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              decoration: const BoxDecoration(
                shape: BoxShape.rectangle,
                color: kPrimaryColor,
              ),
              height: 200.h,
              width: MediaQuery.of(context).size.width,
              child: Column(
                children: [
                  CustomAppBar(
                    text: 'Back',
                    colorIcon: KWhiteColor,
                    colorText: KWhiteColor,
                    sizefont: 24.sp,
                  ),
                  SizedBox(
                    height: 24.h,
                  ),
                  Text(
                    'Forget Password ',
                    style: styles.textStyle24.copyWith(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      color: KWhiteColor,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 85.h,
            ),
            Center(
              child: Text(
                'Mail Address Here',
                style: styles.textStyle24.copyWith(
                  fontFamily: 'Poppins',
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Enter the email address associated with your account. ',
                style: styles.textStyle16.copyWith(
                  fontWeight: FontWeight.w500,
                  color: const Color(0xff0e033880).withOpacity(0.5),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
              child: TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  label: Text(
                    'user@gmail.com',
                    style: TextStyle(
                      color: Color(0xff0E0338),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  prefixIcon: Icon(
                    Icons.email_outlined,
                    color: Color(0xff0E0338),
                  ),
                  suffixIcon: Icon(
                    Icons.check,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(12),
                    ),
                  ),
                ),
              ),
            ),
            ResetPasswordBtn(
              onPressed: () {
                if (emailController.text.isNotEmpty) {
                  context.read<AuthCubit>().resetPassword(
                        email: emailController.text,
                      );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
