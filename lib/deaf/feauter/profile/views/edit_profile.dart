import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/core/widget/custom_navbar.dart';
import 'package:grad/core/widget/custom_popup.dart';
import 'package:grad/deaf/feauter/profile/cubit/profile_cubit.dart';
import 'package:grad/deaf/feauter/profile/views/components/edit_profile_form.dart';
import 'package:grad/deaf/feauter/profile/views/components/pick_profile_image_section.dart';
import 'package:grad/deaf/feauter/profile/views/profile_data_view.dart';

class EnterProfileView extends StatelessWidget {
  static const path = '/edit_profile_view';
  const EnterProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is ProfileLoadingFailed) {
          CustomPopup.show(
            context: context,
            message: state.message,
            rightLabel: 'Ok',
            rightAction: () => GoRouter.of(context).pop(),
          );
        }

        if (state is EditProfileLoadingFailed) {
          CustomPopup.show(
            context: context,
            message: state.message,
            rightLabel: 'Ok',
            rightAction: () => GoRouter.of(context).pop(),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xff0E0338),
          toolbarHeight: 180,
          title: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 245),
                child: TextButton.icon(
                  onPressed: () async {
                    await context.read<ProfileCubit>().editProfile();
                    if (!context.mounted) return;
                    GoRouter.of(context).push(ProfileDataView.path);
                  },
                  label: const Text("Submit"),
                  icon: const Icon(
                    Icons.save,
                    color: Color(0xff710397),
                    size: 32,
                  ),
                ),
              ),
              const EditProfileImageSection(),
              const Text(
                'Edit profile',
                style: TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
        body: const Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.only(top: 32),
                  child: EditProfileForm(),
                ),
              ),
            ),
            NavBarPerson(),
          ],
        ),
      ),
    );
  }
}
