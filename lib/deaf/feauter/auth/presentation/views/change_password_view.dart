import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/deaf/feauter/auth/presentation/manger/authcubit/auth_cubit.dart';

class ChangePasswordView extends StatefulWidget {
  static const path = '/change-password';
  const ChangePasswordView({super.key});

  @override
  State<ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<ChangePasswordView> {
  final oldPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  dispose() {
    oldPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthStates>(
      listener: (context, state) {
        if (state is ChangePasswordSuccessState) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Password changed successfully, you must login now again with the new password.'),
              backgroundColor: Colors.green,
            ),
          );
          GoRouter.of(context).push('/loginview');
        } else if (state is FailedToChangePasswordState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 120,
          backgroundColor: const Color(0xff0E0338),
          title: const Center(
            child: Text(
              'New password ',
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.only(top: 80),
          child: ListView(
            children: [
              const Center(
                child: Text(
                  'Enter new password',
                  style: TextStyle(
                      color: Color(0xff0E0338),
                      fontSize: 35,
                      fontWeight: FontWeight.bold),
                ),
              ),
              const Center(
                child: Text('Please enter your new password and confirm it',
                    style: TextStyle(
                      color: Colors.grey,
                    )),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
                child: TextField(
                  controller: oldPasswordController,
                  decoration: const InputDecoration(
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 32, horizontal: 24),
                    hintText: 'Enter old password',
                    suffixIcon: Icon(
                      Icons.remove_red_eye_outlined,
                      color: Color(0xff153448),
                    ),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12))),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: TextField(
                  controller: newPasswordController,
                  decoration: const InputDecoration(
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 32, horizontal: 24),
                    hintText: 'Enter new password',
                    suffixIcon: Icon(
                      Icons.remove_red_eye_outlined,
                      color: Color(0xff153448),
                    ),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12))),
                  ),
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                child: TextField(
                  controller: confirmPasswordController,
                  decoration: const InputDecoration(
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 32, horizontal: 24),
                    hintText: 'Confirm password',
                    suffixIcon: Icon(
                      Icons.remove_red_eye_outlined,
                      color: Color(0xff153448),
                    ),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12))),
                  ),
                ),
              ),
              _ChangePasswordBtn(
                  oldPasswordController: oldPasswordController,
                  newPasswordController: newPasswordController,
                  confirmPasswordController: confirmPasswordController),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChangePasswordBtn extends StatelessWidget {
  const _ChangePasswordBtn({
    required this.oldPasswordController,
    required this.newPasswordController,
    required this.confirmPasswordController,
  });

  final TextEditingController oldPasswordController;
  final TextEditingController newPasswordController;
  final TextEditingController confirmPasswordController;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthStates>(
      bloc: context.read<AuthCubit>(),
      builder: (context, state) {
        if (state is ChangePasswordLoadingState) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else {
          return _BuildBtn(
            oldPasswordController: oldPasswordController,
            newPasswordController: newPasswordController,
            confirmPasswordController: confirmPasswordController,
          );
        }
      },
    );
  }
}

class _BuildBtn extends StatelessWidget {
  final TextEditingController oldPasswordController;
  final TextEditingController newPasswordController;
  final TextEditingController confirmPasswordController;

  const _BuildBtn({
    required this.oldPasswordController,
    required this.newPasswordController,
    required this.confirmPasswordController,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 32,
        left: 24,
        right: 24,
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff0E0338),
          minimumSize: const Size(1200, 70),
        ),
        onPressed: () {
          context.read<AuthCubit>().changePassword(
                oldPassword: oldPasswordController.text,
                newPassword: newPasswordController.text,
                confirmPassword: confirmPasswordController.text,
              );
        },
        child: const Text(
          'Change ',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
