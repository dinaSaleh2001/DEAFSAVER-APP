import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad/deaf/feauter/profile/cubit/profile_cubit.dart';

class ProfileImageSection extends StatelessWidget {
  const ProfileImageSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final profile = context.read<ProfileCubit>().profileModel;

        if (profile?.image != null) {
          return CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage(profile!.image!),
          );
        } else {
          return const CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage(
              'assets/images/Start.jpg',
            ),
          );
        }
      },
    );
  }
}
