import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/widget/custom_button.dart';
import '../../manger/authcubit/auth_cubit.dart';

class ResetPasswordBtn extends StatelessWidget {
  const ResetPasswordBtn({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthStates>(
      builder: (context, state) {
        final isLoading = state is ResetPasswordLoadingState;
        return CustomButton(
          text: isLoading ? "Loading..." : 'Change Password',
          onPressed: isLoading ? null : onPressed,
        );
      },
    );
  }
}
