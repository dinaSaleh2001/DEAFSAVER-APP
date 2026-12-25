import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/deaf/feauter/friends/cubit/friends_cubit.dart';
import 'package:grad/deaf/feauter/friends/views/components/friend_request_card.dart';

import '../../../../core/widget/custom_popup.dart';

class FriendRequestView extends StatelessWidget {
  static const path = '/friend_request_view';
  const FriendRequestView({super.key});

  _showErrorDialog(BuildContext context, String message) {
    CustomPopup.show(
      context: context,
      message: message,
      rightLabel: 'Ok',
      rightAction: () => GoRouter.of(context).pop(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<FriendsCubit, FriendsState>(
      listener: (context, state) {
        if (state is GetMyAddFriendRequestFailed) {
          _showErrorDialog(context, state.message);
        }

        if (state is ConfirmFriendRequestFailed) {
          _showErrorDialog(context, state.message);
        }

        if (state is RemoveFriendRequestFailed) {
          _showErrorDialog(context, state.message);
        }
      },
      child: Scaffold(
        body: ListView(
          shrinkWrap: true,
          children: const [
            Padding(
              padding: EdgeInsets.all(8.0),
              child: FriendRequestsTopSection(),
            ),
            _BuildItems(),
          ],
        ),
      ),
    );
  }
}

class FriendRequestsTopSection extends StatelessWidget {
  const FriendRequestsTopSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FriendsCubit, FriendsState>(
      builder: (context, state) {
        final myAddFriends = context.read<FriendsCubit>().myAddFriendRequests;

        return Row(
          children: [
            InkWell(
              onTap: () {
                GoRouter.of(context).push(FriendRequestView.path);
              },
              child: const Text(
                'Friend request',
                style: TextStyle(
                    color: Color(0xff0E0338),
                    fontSize: 25,
                    fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 10),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                myAddFriends.length.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  backgroundColor: Color(0xffEB4335),
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _BuildItems extends StatelessWidget {
  const _BuildItems({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FriendsCubit, FriendsState>(
      builder: (context, state) {
        final myAddFriends = context.read<FriendsCubit>().myAddFriendRequests;
        return Column(
          children: List.generate(
            myAddFriends.length,
            (index) => FriendRequestCard(
              key: key,
              friendModel: myAddFriends[index],
            ),
          ),
        );
      },
    );
  }
}
