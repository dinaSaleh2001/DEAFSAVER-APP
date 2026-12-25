// ignore_for_file: prefer_const_constructors_in_immutables, avoid_print

/*import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/constant.dart';
import 'package:grad/core/widget/custom_appBar.dart';
import 'package:grad/core/widget/custom_button.dart';
import 'package:grad/feauter/auth/presentation/manger/authcubit/auth_cubit.dart';
import 'package:grad/feauter/auth/presentation/manger/authcubit/auth_state.dart';
import 'package:grad/feauter/auth/presentation/views/widget/custom_text_fild_item.dart';
import 'package:grad/feauter/auth/presentation/views/widget/custon_text.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

class SignViewBody extends StatefulWidget {
  SignViewBody({
    super.key,
  });

  @override
  State<SignViewBody> createState() => _SignViewBodyState();
}

class _SignViewBodyState extends State<SignViewBody> {
  //late String firstname, lastname, email, phone;

  //TextController to read text entered in text field
  TextEditingController password = TextEditingController();
  TextEditingController confirmpassword = TextEditingController();
  TextEditingController firstname = TextEditingController();
  TextEditingController lastname = TextEditingController();
  TextEditingController email = TextEditingController();

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  bool securetextpasword = true;
  bool securetextconfirmpasword = true;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => AuthCubit(),
        child: BlocConsumer<AuthCubit, AuthStates>(
          listener: (context, State) {
            if (State is RegisterSuccessState) {
              GoRouter.of(context).pushReplacement('/featuredview');
            } else if (State is FailedToRegisterState) {
              showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                        content: Text(
                          'error',
                          style: TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Colors.red,
                      ));
            }
          },
          builder: (BuildContext context, state) {
            return SingleChildScrollView(
              child: Form(
                key: _formkey,
                child: Column(
                  children: [
                    const CustomAppBar(
                      text: 'Sign Up',
                      colorIcon: KWhiteColor,
                      colorText: KWhiteColor,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 80,
                      ),
                      child: Container(
                        decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(50),
                            ),
                            color: Colors.white),
                        child: Column(
                          children: [
                            SizedBox(
                              height: 20.h,
                            ),
                            CustomTextFildItem(
                              title: "First Name",
                              hintText: "Enter your name",
                              prefixicon: const Icon(Icons.person),
                              keyboardType: TextInputType.text,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Please Enter Name';
                                }
                                return null;
                              },
                              /* onSaved: (value) {
                                firstname = value!;
                              },*/
                            ),
                            CustomTextFildItem(
                              title: "Last Name",
                              hintText: "Enter your name",
                              prefixicon: const Icon(Icons.person),
                              keyboardType: TextInputType.text,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Please Enter Name';
                                }
                                return null;
                              },
                              /*  onSaved: (value) {
                                firstname = value!;
                              },*/
                            ),
                            CustomTextFildItem(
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
                              /* onSaved: (value) {
                                email = value;
                              },*/
                            ),
                            CustomTextFildItem(
                              title: "password",
                              hintText: "Enter your password",
                              prefixicon: const Icon(Icons.lock),
                              iconbutton: IconButton(
                                onPressed: () {
                                  setState(() {
                                    securetextpasword = !securetextpasword;
                                  });
                                },
                                icon: Icon(securetextpasword
                                    ? Icons.visibility_off
                                    : Icons.visibility),
                              ),
                              Controller: password,
                              obscureText: securetextpasword,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Please a Enter Password';
                                }
                                return null;
                              },
                              keyboardType: TextInputType.visiblePassword,
                            ),
                            CustomTextFildItem(
                              title: "Confirm password",
                              hintText: "Confirm password",
                              prefixicon: const Icon(Icons.password),
                              iconbutton: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      securetextconfirmpasword =
                                          !securetextconfirmpasword;
                                    });
                                  },
                                  icon: Icon(securetextconfirmpasword
                                      ? Icons.visibility_off
                                      : Icons.visibility)),
                              keyboardType: TextInputType.visiblePassword,
                              Controller: confirmpassword,
                              obscureText: securetextconfirmpasword,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Please re-enter password';
                                }
                                print(password.text);

                                print(confirmpassword.text);

                                if (password.text != confirmpassword.text) {
                                  return "Password does not match";
                                }

                                return null;
                              },
                            ),
                            CustomButton(
                              text: State is RegisterLoadingState
                                  ? "loading..."
                                  : 'Sign Up',
                              onPressed: () {
                                if (_formkey.currentState!.validate()) {
                                  BlocProvider.of<AuthCubit>(context).register(
                                      first_name: firstname.text,
                                      last_name: lastname.text,
                                      email: email.text,
                                      password: password.text,
                                      password2: confirmpassword.text);
                                }
                                /* if (_formkey.currentState!.validate()) {
                          print("successful");
                          GoRouter.of(context).push('/featuredview');
                          /* AwesomeDialog(
                            context: context,
                            animType: AnimType.leftSlide,
                            headerAnimationLoop: false,
                            dialogType: DialogType.success,
                            //showCloseIcon: true,
                            title: 'Succes',
                            desc:
                                'Dialog description here..................................................',
                            btnOkOnPress: () {
                              debugPrint('OnClcik');

                              GoRouter.of(context).push('/featuredview');
                            },
                            btnOkIcon: Icons.check_circle,
                            onDismissCallback: (type) {
                              debugPrint('Dialog Dissmiss from callback $type');
                            },
                          ).show();
*/
                          return;
                        } else {
                          print("UnSuccessfull");
                        }*/
                              },
                            ),
                            CustomText(
                              text1: 'Already have any account? ',
                              text2: ' Login',
                              onTap: () {
                                GoRouter.of(context).push('/loginview');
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
        ));
  }
}*/

//sameh
/*
import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/constant.dart';
import 'package:grad/core/widget/custom_appBar.dart';
import 'package:grad/core/widget/custom_button.dart';
import 'package:grad/feauter/auth/presentation/views/widget/custom_text_fild_item.dart';
import 'package:grad/feauter/auth/presentation/views/widget/custon_text.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

class SignViewBody extends StatefulWidget {
  SignViewBody({
    super.key,
  });

  @override
  State<SignViewBody> createState() => _SignViewBodyState();
}

class _SignViewBodyState extends State<SignViewBody> {
  late String firstname = "",
      lastname = "",
      email = "",
      password1 = 'dinasaleh123',
      password2 = 'dinasaleh123';

  //TextController to read text entered in text field
  TextEditingController password = TextEditingController();
  TextEditingController confirmpassword = TextEditingController();

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  bool securetextpasword = true;
  bool securetextconfirmpasword = true;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: _formkey,
        child: Column(
          children: [
            const CustomAppBar(
              text: 'Sign Up',
              colorIcon: KWhiteColor,
              colorText: KWhiteColor,
            ),
            Padding(
              padding: const EdgeInsets.only(
                top: 80,
              ),
              child: Container(
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(50),
                    ),
                    color: Colors.white),
                child: Column(
                  children: [
                    SizedBox(
                      height: 20.h,
                    ),
                    CustomTextFildItem(
                      onChange: (value) {
                        firstname = value!;
                      },
                      title: "First Name",
                      hintText: "Enter your name",
                      prefixicon: const Icon(Icons.person),
                      keyboardType: TextInputType.text,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please Enter Name';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        firstname = value!;
                      },
                    ),
                    CustomTextFildItem(
                      title: "Last Name",
                      hintText: "Enter your name",
                      prefixicon: const Icon(Icons.person),
                      keyboardType: TextInputType.text,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please Enter Name';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        lastname = value!;
                      },
                    ),
                    CustomTextFildItem(
                      title: "Email",
                      hintText: "Enter your email",
                      prefixicon: const Icon(Icons.email),
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please a Enter';
                        }
                        if (!RegExp("^[a-zA-Z0-9+_.-]+@[a-zA-Z0-9.-]+.[a-z]")
                            .hasMatch(value)) {
                          return 'Please a valid Email';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        email = value!;
                      },
                    ),
                    CustomTextFildItem(
                      title: "password",
                      hintText: "Enter your password",
                      prefixicon: const Icon(Icons.lock),
                      iconbutton: IconButton(
                        onPressed: () {
                          setState(() {
                            securetextpasword = !securetextpasword;
                          });
                        },
                        icon: Icon(securetextpasword
                            ? Icons.visibility_off
                            : Icons.visibility),
                      ),
                      Controller: password,
                      obscureText: securetextpasword,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please a Enter Password';
                        }
                        return null;
                      },
                      keyboardType: TextInputType.visiblePassword,
                    ),
                    CustomTextFildItem(
                      title: "Confirm password",
                      hintText: "Confirm password",
                      prefixicon: const Icon(Icons.password),
                      iconbutton: IconButton(
                          onPressed: () {
                            setState(() {
                              securetextconfirmpasword =
                                  !securetextconfirmpasword;
                            });
                          },
                          icon: Icon(securetextconfirmpasword
                              ? Icons.visibility_off
                              : Icons.visibility)),
                      keyboardType: TextInputType.visiblePassword,
                      Controller: confirmpassword,
                      obscureText: securetextconfirmpasword,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please re-enter password';
                        }
                        print(password.text);

                        print(confirmpassword.text);

                        if (password.text != confirmpassword.text) {
                          return "Password does not match";
                        }

                        return null;
                      },
                    ),
                    CustomButton(
                      text: 'Sign Up',
                      onPressed: () {
                        register();

                        /* if (_formkey.currentState!.validate()) {
                          print("successful");
                          GoRouter.of(context).push('/featuredview');
                          /* AwesomeDialog(
                            context: context,
                            animType: AnimType.leftSlide,
                            headerAnimationLoop: false,
                            dialogType: DialogType.success,
                            //showCloseIcon: true,
                            title: 'Succes',
                            desc:
                                'Dialog description here..................................................',
                            btnOkOnPress: () {
                              debugPrint('OnClcik');

                              GoRouter.of(context).push('/featuredview');
                            },
                            btnOkIcon: Icons.check_circle,
                            onDismissCallback: (type) {
                              debugPrint('Dialog Dissmiss from callback $type');
                            },
                          ).show();
*/
                          return;
                        } else {
                          print("UnSuccessfull");
                        }*/
                      },
                    ),
                    CustomText(
                      text1: 'Already have any account? ',
                      text2: ' Login',
                      onTap: () {
                        GoRouter.of(context).push('/loginview');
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
  }

  void register() async {
    try {
      Response response = await http.post(
        Uri.parse("https://deafsaver.pythonanywhere.com/accounts/api/register"),
        body: {
          'first_name': firstname,
          'last_name': lastname,
          'email': email,
          'password': "alaaali1253",
          'password2': "alaaali1253",
          "is_volunteer": false
        },
      );

      if (response.statusCode == 200) {
        var responseBody = jsonDecode(response.body);
        // Handle response data here if needed
        print(responseBody);
        // Navigate to next screen or perform other actions based on response
      } else {
        // Handle non-200 status code, such as displaying an error message
        print('Registration failed: ${response.statusCode}');
      }
    } catch (e) {
      // Handle any exceptions that occur during the HTTP request
      print('Error during registration: $e');
      print(firstname);
      print(lastname);
      print(email);
    }
  }

  /*void register(
      {required String firstname,
      required String lastname,
      required String email,
      required String password,
      required String confirmpassword}) async {
    Response response = await http.post(
        Uri.parse("https://deafsaver.pythonanywhere.com/accounts/api/register"),
        body: {
          'first_name': firstname,
          'last_name': lastname,
          'email': email,
          'password': password,
          'password2': confirmpassword,
        }).then((res) => {
                if(res.statusCode == 200) {
                  return ( firstname)
                }
              });
    var responseBody = jsonDecode(response.body);
  
  }*/
*/

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/constant.dart';
import 'package:grad/core/widget/custom_appBar.dart';
import 'package:grad/core/widget/custom_button.dart';
import 'package:grad/deaf/feauter/auth/presentation/manger/authcubit/auth_cubit.dart';
import 'package:grad/deaf/feauter/auth/presentation/views/widget/custom_text_fild_item.dart';
import 'package:grad/deaf/feauter/auth/presentation/views/widget/custon_text.dart';

import '../../../../../../config/service_locator.dart';
import '../../../../../../core/widget/custom_popup.dart';

class SignViewBody extends StatefulWidget {
  const SignViewBody({Key? key}) : super(key: key);

  @override
  State<SignViewBody> createState() => _SignViewBodyState();
}

class _SignViewBodyState extends State<SignViewBody> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String? _accountType="Deaf";

  bool _obscureTextPassword = true;
  bool _obscureTextConfirmPassword = true;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AuthCubit>(),
      child: BlocConsumer<AuthCubit, AuthStates>(
        listener: (context, state) {
          if (state is RegisterSuccessState) {
            GoRouter.of(context).push('/featuredview');
          } else if (state is FailedToRegisterState) {
            /*   showDialog(
              context: context,
              builder: (context) => AlertDialog(
                content: Text(
                  'Failed to register. Please try again.',
                  style: TextStyle(color: Colors.white),
                ),
                backgroundColor: Colors.red,
              ),
            );*/
            CustomPopup.show(
              context: context,
              message: 'Failed to sign up. Please try again.',
              rightLabel: 'Ok',
              rightAction: () => GoRouter.of(context).pop(),
            );
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // استخدام حاوية لشريط التطبيق المخصص
                  const CustomAppBar(
                    text: 'Sign Up',
                    colorIcon: Colors.white,
                    colorText: Colors.white,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 80),
                    child: Container(
                      decoration: const BoxDecoration(
                        borderRadius:
                            BorderRadius.only(topLeft: Radius.circular(50)),
                        color: Colors.white,
                      ),
                      child: Column(
                        children: [
                          const SizedBox(height: 20),
                          // اختصار لمجموعة حقول النص
                          Column(
                            children: [
                              CustomTextFildItem(
                                title: "First Name",
                                hintText: "Enter your name",
                                prefixicon: const Icon(Icons.person),
                                keyboardType: TextInputType.text,
                                controller: _firstNameController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter your first name';
                                  }
                                  return null;
                                },
                              ),
                              CustomTextFildItem(
                                title: "Last Name",
                                hintText: "Enter your name",
                                prefixicon: const Icon(Icons.person),
                                keyboardType: TextInputType.text,
                                controller: _lastNameController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter your last name';
                                  }
                                  return null;
                                },
                              ),
                              CustomTextFildItem(
                                title: "Email",
                                hintText: "Enter your email",
                                prefixicon: const Icon(Icons.email),
                                keyboardType: TextInputType.emailAddress,
                                controller: _emailController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter your email';
                                  }
                                  if (!RegExp(
                                          r"^[a-zA-Z0-9+_.-]+@[a-zA-Z0-9.-]+\.[a-z]")
                                      .hasMatch(value)) {
                                    return 'Please enter a valid email';
                                  }
                                  return null;
                                },
                              ),
                              CustomTextFildItem(
                                title: "Password",
                                hintText: "Enter your password",
                                prefixicon: const Icon(Icons.lock),
                                suffixicon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      _obscureTextPassword =
                                          !_obscureTextPassword;
                                    });
                                  },
                                  icon: Icon(_obscureTextPassword
                                      ? Icons.visibility_off
                                      : Icons.visibility),
                                ),
                                obscureText: _obscureTextPassword,
                                keyboardType: TextInputType.visiblePassword,
                                controller: _passwordController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter a password';
                                  }
                                  return null;
                                },
                              ),
                              CustomTextFildItem(
                                title: "Confirm Password",
                                hintText: "Confirm your password",
                                prefixicon: const Icon(Icons.password),
                                suffixicon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      _obscureTextConfirmPassword =
                                          !_obscureTextConfirmPassword;
                                    });
                                  },
                                  icon: Icon(_obscureTextConfirmPassword
                                      ? Icons.visibility_off
                                      : Icons.visibility),
                                ),
                                obscureText: _obscureTextConfirmPassword,
                                keyboardType: TextInputType.visiblePassword,
                                controller: _confirmPasswordController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please confirm your password';
                                  }
                                  if (_passwordController.text !=
                                      _confirmPasswordController.text) {
                                    return 'Passwords do not match';
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),

                          Padding(
                            padding: const EdgeInsets.only(

                              left: 49,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                ListTile(
                                  title: const Text('Deaf'),
                                  leading: Radio<String>(
                                    value: 'Deaf',
                                    groupValue: _accountType,
                                    onChanged: (String? value) {
                                      setState(() {
                                        _accountType = value;
                                      });
                                    },
                                  ),
                                ),
                                ListTile(
                                  title: const Text('Volunteer'),
                                  leading: Radio<String>(
                                    value: 'Volunteer',
                                    groupValue: _accountType,
                                    onChanged: (String? value) {
                                      setState(() {
                                        _accountType = value;
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          CustomButton(
                            text: state is RegisterLoadingState
                                ? "Loading..."
                                : 'Sign Up',
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                BlocProvider.of<AuthCubit>(context).register(
                                  firstName: _firstNameController.text,
                                  lastName: _lastNameController.text,
                                  email: _emailController.text,
                                  password: _passwordController.text,
                                  confirmPassword:
                                      _confirmPasswordController.text, isVolunteer: _accountType=="Volunteer",
                                );
                              }
                              firstname = _firstNameController.text;
                            },
                          ),
                          CustomText(
                            text1: 'Already have an account? ',
                            text2: 'Login',
                            onTap: () {
                              GoRouter.of(context).push('/loginview');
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
/*
class AuthCubit extends Cubit<AuthStates> {
  AuthCubit() : super(AuthInitialState());
  Future<void> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String confirmPassword,
    required bool isvolunteer,
  }) async {
    emit(RegisterLoadingState());
    try {
      final response = await http.post(
        Uri.parse("https://deafsaver.pythonanywhere.com/accounts/api/register"),
        body: jsonEncode({
          'first_name': firstName,
          'last_name': lastName,
          'email': email,
          'password': password,
          'password2': confirmPassword,
          'is_volunteer': isvolunteer,
        }),
        headers: {'Content-Type': 'application/json'},
      );
      if (response.statusCode == 201) {
        emit(RegisterSuccessState());
      } else {
        emit(FailedToRegisterState());
      }
    } catch (e) {
      print(e);
      emit(FailedToRegisterState());
    }
  }

  /*Future<void> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String confirmPassword,
    required bool isvolunteer,
  }) async {
    emit(RegisterLoadingState());
    try {
      final response = await http.post(
        Uri.parse("https://deafsaver.pythonanywhere.com/accounts/api/register"),
        body: jsonEncode({
          'first_name': firstName,
          'last_name': lastName,
          'email': email,
          'password': password,
          'password2': confirmPassword,
          'is_volunteer': isvolunteer,
        }),
        headers: {'Content-Type': 'application/json'},
      );
      if (response.statusCode == 201) {
        emit(RegisterSuccessState());
      } else {
        emit(FailedToRegisterState());
      }
    } catch (e) {
      print(e);
      emit(FailedToRegisterState());
    }
  }
*/
}

abstract class AuthStates {}

class AuthInitialState extends AuthStates {}

class RegisterLoadingState extends AuthStates {}

class RegisterSuccessState extends AuthStates {}

class FailedToRegisterState extends AuthStates {}
*/