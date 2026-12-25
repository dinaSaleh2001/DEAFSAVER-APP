import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad/deaf/feauter/profile/cubit/profile_cubit.dart';

class EditProfileImageSection extends StatelessWidget {
  const EditProfileImageSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final profile = context.read<ProfileCubit>().profileModel;
        final pickedImage = context.read<ProfileCubit>().pickedImagePath;

        if (pickedImage != null) {
          return Stack(
            alignment: Alignment.center,
            children: [
              Center(
                child: CircleAvatar(
                  radius: 40,
                  backgroundImage: FileImage(File(pickedImage)),
                ),
              ),
              InkWell(
                onTap: () {
                  context.read<ProfileCubit>().clearPickedImage();
                },
                child: const CircleAvatar(
                  backgroundColor: Colors.red,
                  radius: 10,
                  child: Icon(
                    Icons.clear,
                    color: Colors.white,
                    size: 10,
                  ),
                ),
              ),
            ],
          );
        }

        if (profile?.image != null) {
          return Stack(
            alignment: Alignment.center,
            children: [
              Center(
                child: CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage(
                    profile!.image!,
                  ),
                ),
              ),
              IconButton(
                onPressed: () async {
                  await context.read<ProfileCubit>().pickImage();
                },
                icon: const Icon(
                  Icons.camera_alt,
                  color: Colors.white,
                ),
              ),
            ],
          );
        }

        return Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              const CircleAvatar(
                radius: 40,
                backgroundImage: AssetImage(
                  'assets/images/Start.jpg',
                ),
              ),
              IconButton(
                onPressed: () async {
                  await context.read<ProfileCubit>().pickImage();
                },
                icon: const Icon(
                  Icons.camera_alt,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
