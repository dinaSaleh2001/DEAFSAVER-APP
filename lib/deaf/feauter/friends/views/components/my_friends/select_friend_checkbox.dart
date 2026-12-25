import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad/core/models/friend_model.dart';

import '../../../cubit/friends_cubit.dart';

class SelectFriendCheckbox extends StatelessWidget {
  const SelectFriendCheckbox({super.key, required this.model});

  final FriendModel model;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FriendsCubit, FriendsState>(
      builder: (context, state) {
        final selectedFriends = context.read<FriendsCubit>().selectedFriendsIds;

        final isSelected = selectedFriends.contains(model.userId);

        return Checkbox(
          value: isSelected,
          activeColor: const Color(0xff710397),
          tristate: true,
          onChanged: (newBool) {
            final id = model.id;
            if (newBool != null && newBool) {
              context.read<FriendsCubit>().selectFriend(id);
            } else {
              context.read<FriendsCubit>().unselectFriend(id);
            }
          },
        );
      },
    );
  }
}
