import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad/deaf/Category/category_item2.dart';
import 'package:grad/deaf/feauter/profile/cubit/profile_cubit.dart';

class ProfileDataInfo extends StatelessWidget {
  const ProfileDataInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final profile = context.read<ProfileCubit>().profileModel;
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(top: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 CategoryItem2(text1: 'Name', text2: profile?.name??""),
                const Divider(),
                CategoryItem2(text1: 'Email', text2: profile?.email ?? ""),
                const Divider(),
                CategoryItem2(text1: 'Phone ', text2: profile?.phone ?? ""),
                const Divider(),
                CategoryItem2(text1: 'Address', text2:profile?.address ?? ""),
                const Divider(),
                const CategoryItem2(text1: 'Language', text2: 'Arabic'),
                // Spacer(),
                // Padding(
                //   padding: EdgeInsets.only(top: 89),
                //   child: NavBar(),
                // ),
              ],
            ),
          ),
        );
      },
    );
  }
}
