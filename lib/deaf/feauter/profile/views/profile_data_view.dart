import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/core/widget/custom_navbar.dart';
import 'package:grad/core/widget/custom_popup.dart';
import 'package:grad/deaf/feauter/profile/cubit/profile_cubit.dart';
import 'package:grad/deaf/feauter/profile/views/components/profile_image_section.dart';
import 'package:grad/deaf/pages/settings.dart';

import 'components/profile_data_info.dart';

class ProfileDataView extends StatelessWidget {
  static const String path = '/profile_data_view';

  const ProfileDataView({super.key});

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
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xff0E0338),
          toolbarHeight: 250,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) {
                      return const Setting();
                    }),
                  );
                },
                icon: const Icon(
                  Icons.settings,
                  color: Color(0xff710397),
                  size: 32,
                ),
              ),
              const SizedBox(height: 25),
              const Center(
                child: ProfileImageSection(),
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
        body: const Column(
          children: [
            ProfileDataInfo(),
            Spacer(),
            NavBarsetting(),
          ],
        ),
      ),
    );
  }
}
