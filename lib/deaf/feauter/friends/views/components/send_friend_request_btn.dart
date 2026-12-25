import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grad/core/models/friend_model.dart';
import 'package:grad/deaf/feauter/friends/cubit/friends_cubit.dart';

class SendFriendRequestBtn extends StatelessWidget {
  const SendFriendRequestBtn({super.key, required this.friendModel});

  final FriendModel friendModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xff0E0338),
        borderRadius: BorderRadius.circular(16),
      ),
      width: 125.w,
      height: 35.h,
      child: BlocBuilder<FriendsCubit, FriendsState>(
        builder: (context, state) {
          bool isLoading = state is SendFriendRequestLoading &&
              state.username == friendModel.username;
          if (isLoading) {
            return Center(
              child: SizedBox(
                height: 20.r,
                width: 20.r,
                child: const CircularProgressIndicator(
                  color: Colors.white,
                ),
              ),
            );
          }

          final myFriendIds = context.read<FriendsCubit>().myFriendIds;
          final myAddFriendRequestIds =
              context.read<FriendsCubit>().myAddFriendRequestIds;

          final isFriend = myFriendIds.contains(
            friendModel.id,
          );
          final isPendingAddFriend = myAddFriendRequestIds.contains(
            friendModel.id,
          );

          if (isFriend) {
            return const Icon(
              Icons.check,
              color: Colors.white,
            );
          }
          if (isPendingAddFriend) {
            return const Icon(
              Icons.timer,
              color: Colors.white,
            );
          }
          return InkWell(
            onTap: isFriend ? null : () => _onSendFriendRequest(context),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add_circle,
                  color: Colors.white,
                ),
                SizedBox(width: 10),
                Text(
                  "Add friend",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  _onSendFriendRequest(BuildContext context) {
    context.read<FriendsCubit>().sendFriendRequest(friendModel);
  }
}
