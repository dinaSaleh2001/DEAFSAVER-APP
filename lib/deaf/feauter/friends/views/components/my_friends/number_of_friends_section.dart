import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad/deaf/feauter/friends/cubit/friends_cubit.dart';

class NumberOfFriendsSection extends StatelessWidget {
  const NumberOfFriendsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FriendsCubit, FriendsState>(
      builder: (context, state) {
        final numOfFriends = context.read<FriendsCubit>().myFriends.length;
        return Text(
          '$numOfFriends available',
          style: const TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        );
      },
    );
  }
}
