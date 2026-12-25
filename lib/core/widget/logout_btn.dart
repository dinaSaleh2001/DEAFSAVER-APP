import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/config/service_locator.dart';
import 'package:grad/core/widget/custom_popup.dart';
import 'package:grad/deaf/feauter/auth/presentation/manger/authcubit/auth_cubit.dart';

class LogoutBtn extends StatelessWidget {
  const LogoutBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AuthCubit>(
      create: (context) => sl<AuthCubit>(),
      child: const _BuildBtn(),
    );
  }
}

class _BuildBtn extends StatelessWidget {
  const _BuildBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        CustomPopup.showWithWrapper(
          context,
          wrapper: BlocProvider(
            create: (context) => sl<AuthCubit>(),
            child: CustomPopup(
              message: 'Are you sure you want to log out?',
              leftLabel: 'Yes',
              rightLabel: 'No',
              leftAction: () => _logout(context),
              rightAction: () => GoRouter.of(context).pop(),
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(left: 16),
        child: const Text(
          'log out',
          style: TextStyle(fontSize: 32, color: Color(0xffF11B09)),
        ),
      ),
    );
  }

  _logout(BuildContext context) {
    context.read<AuthCubit>().logout();
    if (context.mounted) {
      GoRouter.of(context).go('/loginview');
    }
  }
}
