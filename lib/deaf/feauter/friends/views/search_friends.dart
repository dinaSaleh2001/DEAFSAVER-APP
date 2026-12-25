import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/constant.dart';
import 'package:grad/core/widget/custom_navbar.dart';
import 'package:grad/deaf/Category/appbar.dart';
import 'package:grad/deaf/feauter/friends/cubit/friends_cubit.dart';
import 'package:grad/deaf/feauter/friends/views/components/friends_builder.dart';
import 'package:grad/deaf/feauter/friends/views/my_friends_view.dart';

class SearchFriendView extends StatelessWidget {
  static const path = '/search_friend_view';

  const SearchFriendView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppBarItem(
            colorIcon: kPrimaryColor,
            onPressed: () {
              GoRouter.of(context).push(MyFriendsView.path);
            },
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
            child: TextField(
              onChanged: (value) {
                context.read<FriendsCubit>().searchOnFriends(value);
              },
              decoration: InputDecoration(
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                prefixIcon: const Icon(
                  Icons.search,
                  size: 32,
                  color: Color(0xff0E0338),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(1000),
                ),
                hintText: 'search by  user name',
              ),
            ),
          ),
          const SizedBox(height: 25),
          const Expanded(
            child: FriendsBuilder(),
          ),
          const SizedBox(height: 25),
          // Spacer(),
          const NavBarAdd(),
        ],
      ),
    );
  }
}
