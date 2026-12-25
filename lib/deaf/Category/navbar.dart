import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/deaf/feauter/friends/views/search_friends.dart';
import 'package:grad/deaf/feauter/profile/views/profile_data_view.dart';
import 'package:grad/deaf/pages/settings.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 32),
      color: const Color(0xff949494),
      height: 36,
      width: double.infinity,
      child: Row(children: [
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
            Icons.person_2,
            color: Color(0xffD9D9D9),
          ),
        ),
        const Spacer(
          flex: 1,
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.auto_awesome,
            color: Color(0xffD9D9D9),
          ),
        ),
        const Spacer(
          flex: 2,
        ),
        IconButton(
          onPressed: () {
            GoRouter.of(context).push(SearchFriendView.path);
          },
          icon: const Icon(
            Icons.add_circle,
            color: Color(0xffD9D9D9),
          ),
        ),
        const Spacer(
          flex: 2,
        ),
        IconButton(
          onPressed: () {
            GoRouter.of(context).push(ProfileDataView.path);
          },
          icon: const Icon(
            Icons.settings,
            color: Color(0xffD9D9D9),
          ),
        ),
        const Spacer(
          flex: 3,
        ),
      ]),
    );
  }
}
