import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/core/models/friend_model.dart';
import 'package:grad/deaf/feauter/friends/cubit/friends_cubit.dart';
import 'package:grad/deaf/feauter/friends/views/components/my_friends/select_friends.dart';

import '../../../../../../core/widget/custom_popup.dart';

class MyFriendsListBuilder extends StatelessWidget {
  const MyFriendsListBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FriendsCubit, FriendsState>(
      listener: (context, state) {
        if (state is SearchOnFriendsFailed) {
          CustomPopup.show(
            context: context,
            message: state.message,
            rightLabel: 'Ok',
            rightAction: () => GoRouter.of(context).pop(),
          );
        }
      },
      builder: (context, state) {
        if (state is SearchOnFriendsLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final list = listModels(context);
        if (list.isEmpty) {
          return const NoFriendsSection();
        }

        return ListView.builder(
          itemBuilder: (context, index) {
            return SelectFriends(model: list[index]);
          },
          itemCount: list.length,
        );
      },
    );
  }

  List<FriendModel> listModels(BuildContext context) {
    final isSearchEnable = context.read<FriendsCubit>().isSearchEnable;
    if (isSearchEnable) {
      return context.read<FriendsCubit>().searchOnMyFriendsResult;
    }
    return context.read<FriendsCubit>().myFriends;
  }
}

class NoFriendsSection extends StatelessWidget {
  const NoFriendsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Image.asset(
              'assets/images/photo_2024-05-31_00-09-09.jpg',
              width: MediaQuery.sizeOf(context).width * .5,
            ),
          ),
        ),
        const Text(
          'No Friends',
          style: TextStyle(color: Color(0xff0E0338), fontSize: 30),
        ),
        const Text(
          'You don’t have friends ,to add friends you ',
          style: TextStyle(color: Colors.grey, fontSize: 18),
        ),
        const Text(
          'can enter their user name and add.',
          style: TextStyle(color: Colors.grey, fontSize: 18),
        ),
        const SizedBox(height: 50),
      ],
    );
  }
}
