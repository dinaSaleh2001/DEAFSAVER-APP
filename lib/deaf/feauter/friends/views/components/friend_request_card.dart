import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad/core/models/friend_model.dart';
import 'package:grad/deaf/feauter/friends/cubit/friends_cubit.dart';

class FriendRequestCard extends StatelessWidget {
  const FriendRequestCard({
    required super.key,
    required this.friendModel,
  });

  final FriendModel friendModel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: friendModel.imageUrl != null
                ? NetworkImage(
                    friendModel.imageUrl!,
                  )
                : const AssetImage("assets/images/Start.jpg")
                    as ImageProvider<Object>?,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                friendModel.username,
                style: const TextStyle(color: Color(0xff0E0338), fontSize: 20),
              ),
            ),
          ),
          _ConfirmBtn(friendModel: friendModel),
          const SizedBox(width: 5),
          _DeleteBtn(friendModel: friendModel),
        ],
      ),
    );
  }
}

class _DeleteBtn extends StatelessWidget {
  const _DeleteBtn({
    required this.friendModel,
  });

  final FriendModel friendModel;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FriendsCubit, FriendsState>(
      builder: (context, state) {
        if (state is RemoveFriendRequestLoading) {
          return const CircularProgressIndicator();
        }
        return ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xff0E0338),
            minimumSize: const Size(30, 40),
          ),
          onPressed: () {
            context.read<FriendsCubit>().removeFriendRequest(friendModel);
          },
          child: const Text(
            'Delete',
            style: TextStyle(color: Colors.white),
          ),
        );
      },
    );
  }
}

class _ConfirmBtn extends StatelessWidget {
  const _ConfirmBtn({
    required this.friendModel,
  });

  final FriendModel friendModel;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FriendsCubit, FriendsState>(
      builder: (context, state) {
        if (state is ConfirmFriendRequestLoading &&
            state.username == friendModel.username) {
          return const CircularProgressIndicator();
        }
        return ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xff0E0338),
            minimumSize: const Size(30, 40),
          ),
          onPressed: () {
            context.read<FriendsCubit>().confirmFriendRequest(friendModel);
          },
          child: const Text(
            'Confirm',
            style: TextStyle(color: Colors.white),
          ),
        );
      },
    );
  }
}
