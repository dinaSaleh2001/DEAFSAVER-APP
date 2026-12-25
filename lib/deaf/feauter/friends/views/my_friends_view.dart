import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad/constant.dart';
import 'package:grad/core/utils/location_helper.dart';
import 'package:grad/deaf/Category/appbar.dart';
import 'package:grad/deaf/feauter/featured/views/featured_view.dart';
import 'package:grad/deaf/feauter/friends/cubit/friends_cubit.dart';
import 'package:grad/deaf/feauter/friends/views/components/my_friends/number_of_friends_section.dart';
import 'package:grad/deaf/pages/settings.dart';

import 'components/my_friends/my_friends_builder.dart';

class MyFriendsView extends StatelessWidget {
  static const path = "/my_friends_view";
  const MyFriendsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar:         ElevatedButton(
          style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xff0E0338),
              ),
          onPressed: ()async {
           context.read<FriendsCubit>().sendNotificationToFriends();
          },
          child: const Text(
            'Send Location',
            style: TextStyle(color: Colors.white),
          )),
      body: Padding(
        padding: const EdgeInsets.only(left: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppBarItem(
              colorIcon: kPrimaryColor,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) {
                    return const Setting();
                  }),
                );
              },
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) {
                    return const FeaturedView();
                  }),
                );
              },
            ),
            const Text(
              'Your friends',
              style: TextStyle(
                color: Color(0xff0E0338),
                fontSize: 32,
              ),
            ),
            const NumberOfFriendsSection(),
            Padding(
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'All friends',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                      color: Color(0xff1F0683),
                    ),
                  ),
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff0E0338),
                          minimumSize: const Size(95, 30)),
                      onPressed: () {},
                      child: const Text(
                        '+ ADD MORE',
                        style: TextStyle(color: Colors.white),
                      ))
                ],
              ),
            ),
            const Divider(thickness: 2),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
              child: TextField(
                controller:
                    context.read<FriendsCubit>().searchOnMyFriendsController,
                onTap: () {
                  // GoRouter.of(context).push(SearchFriendView.path);
                },
                decoration: InputDecoration(
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 11, horizontal: 24),
                  prefixIcon: const Icon(
                    Icons.search,
                    size: 32,
                    color: Color(0xff0E0338),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                  hintText: 'search by  user name',
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(
                right: 26,
              ),
              child: Text(
                'send location to:',
                style: TextStyle(
                    color: Color(0xff0E0338), fontWeight: FontWeight.w400),
              ),
            ),
            const SizedBox(height: 16),
            const Expanded(
              child: MyFriendsListBuilder(),
            ),
          ],
        ),
      ),
    );
  }
}
