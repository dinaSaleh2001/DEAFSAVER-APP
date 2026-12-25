import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad/deaf/Category/category_item.dart';
import 'package:grad/deaf/feauter/profile/cubit/profile_cubit.dart';

class EditProfileForm extends StatefulWidget {
  const EditProfileForm({super.key});

  @override
  State<EditProfileForm> createState() => _EditProfileFormState();
}

class _EditProfileFormState extends State<EditProfileForm> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      buildWhen: (previous, current) {
        final states = [
          ProfileLoading,
          ProfileLoadingSuccess,
          ProfileLoadingFailed,
        ];

        return states.contains(current.runtimeType);
      },
      builder: (context, state) {
        return Column(
          children: [
            CategoryItem(
              label: 'Name',
              textEditingController:
                  context.read<ProfileCubit>().nameController,
            ),
            CategoryItem(
              label: 'Phone',
              textEditingController:
                  context.read<ProfileCubit>().phoneController,
            ),
            CategoryItem(
              label: 'Address',
              textEditingController:
                  context.read<ProfileCubit>().addressController,
            ),
            // CategoryItem(text: 'Language'),
          ],
        );
      },
    );
  }
}
