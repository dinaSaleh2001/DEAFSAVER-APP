import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad/deaf/feauter/friends/cubit/friends_cubit.dart';
import 'package:grad/deaf/feauter/friends/views/components/friend_card.dart';

class FriendsBuilder extends StatelessWidget {
  const FriendsBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FriendsCubit, FriendsState>(
      builder: (context, state) {
        if (state is SearchOnFriendsLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final friends = context.read<FriendsCubit>().friends;

        return ListView.builder(
          // shrinkWrap: true,
          itemBuilder: (context, index) {
            return FriendCard(
              friendModel: friends[index],
            );
          },
          itemCount: friends.length,
        );
      },
    );
  }
}
