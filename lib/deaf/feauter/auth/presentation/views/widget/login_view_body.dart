// ignore_for_file: avoid_print
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/constant.dart';
import 'package:grad/core/utils/text_style.dart';
import 'package:grad/core/widget/custom_button.dart';
import 'package:grad/deaf/feauter/auth/presentation/manger/authcubit/auth_cubit.dart';
import 'package:grad/deaf/feauter/auth/presentation/views/reset_password.dart';
import 'package:grad/deaf/feauter/auth/presentation/views/widget/custom_text_fild_item.dart';
import 'package:grad/deaf/feauter/auth/presentation/views/widget/custon_text.dart';

import '../../../../../../config/service_locator.dart';
import '../../../../../../core/widget/custom_popup.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  //late String email;

  //TextController to read text entered in text field
  TextEditingController password = TextEditingController();
  TextEditingController email = TextEditingController();

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  bool securetextloginpasword = true;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AuthCubit>(),
      child: BlocConsumer<AuthCubit, AuthStates>(
        listener: (context, state) {
          if (state is LoginSuccessState) {
            print('success');
            GoRouter.of(context).pushReplacement('/featuredview');
          }
          if (state is FailedToLoginState) {
            /* ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Container(
              alignment: Alignment.center,
              height: 50,
              child: Text(
                'Failed to login. Please try again.',
                style: TextStyle(color: Colors.white),
              ),
              //Text(state.message),
            )));*/

            CustomPopup.show(
              context: context,
              message: 'Failed to login. Please try again.',
              rightLabel: 'Ok',
              rightAction: () {
                GoRouter.of(context).pop();
              },
            );
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            child: Form(
              key: _formkey,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 120,
                    ),
                    child: Container(
                      height: MediaQuery.of(context).size.height * 1.1,
                      decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(50),
                          ),
                          color: Colors.white),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 32.h,
                          ),
                          Text(
                            'Login',
                            style: TextStyle(
                              fontSize: 32.sp,
                              color: kPrimaryColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          CustomTextFildItem(
                            controller: email,
                            title: "Email",
                            hintText: "Enter your email",
                            prefixicon: const Icon(Icons.email),
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Please a Enter';
                              }
                              if (!RegExp(
                                      "^[a-zA-Z0-9+_.-]+@[a-zA-Z0-9.-]+.[a-z]")
                                  .hasMatch(value)) {
                                return 'Please a valid Email';
                              }
                              return null;
                            },
                          ),
                          CustomTextFildItem(
                            title: "password",
                            hintText: "Enter your password",
                            prefixicon: const Icon(Icons.lock),
                            suffixicon: IconButton(
                              onPressed: () {
                                setState(() {
                                  securetextloginpasword =
                                      !securetextloginpasword;
                                });
                              },
                              icon: Icon(securetextloginpasword
                                  ? Icons.visibility_off
                                  : Icons.visibility),
                            ),
                            controller: password,
                            obscureText: securetextloginpasword,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Please a Enter Password';
                              }
                              return null;
                            },
                            keyboardType: TextInputType.visiblePassword,
                          ),
                          CustomButton(
                            text: state is LoginLoadingState
                                ? 'Loading...'
                                : 'Log in',
                            onPressed: () {
                              name = email.text;
                              //  GoRouter.of(context).push('/featuredview');
                              if (_formkey.currentState!.validate() == true) {
                                BlocProvider.of<AuthCubit>(context).login(
                                    email: email.text, password: password.text);
                              }

                              /*  if (_formkey.currentState!.validate()) {
                          print("successful");
                          GoRouter.of(context).push('/featuredview');

                          return;
                        } else {
                          print("UnSuccessfull");
                        }*/
                            },
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 45),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton(
                                    onPressed: () {
                                      //ResetPassword
                                      GoRouter.of(context).push(
                                        ResetPasswordView.path,
                                      );
                                    },
                                    child: Text(
                                      'Forget Password',
                                      style: styles.textStyle16.copyWith(
                                        color: kPrimaryColor,
                                        fontWeight: FontWeight.w500,
                                        decoration: TextDecoration.underline,
                                        decorationThickness: 2,
                                      ),
                                    )),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 32.h,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Divider(
                                  color: kPrimaryColor,
                                  thickness: 2,
                                  height: 20.h,
                                  indent: 20.h,
                                  endIndent: 20,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0,
                                ),
                                child: Text(
                                  'Or continue with',
                                  style: styles.textStyle16.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: kPrimaryColor,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Divider(
                                  color: kPrimaryColor,
                                  thickness: 2,
                                  height: 20.h,
                                  indent: 20,
                                  endIndent: 20,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 24.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              IconButton(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.facebook,
                                  color: const Color(0xff0165E1),
                                  size: 40.sp,
                                ),
                              ),
                              IconButton(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.g_mobiledata,
                                  size: 40.sp,
                                ),
                              ),
                              IconButton(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.apple,
                                  color: Colors.black,
                                  size: 40.sp,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 40.h,
                          ),
                          CustomText(
                            text1: 'Don’t have any account?  ',
                            text2: 'Sign Up',
                            onTap: () {
                              GoRouter.of(context).pop('/');
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
