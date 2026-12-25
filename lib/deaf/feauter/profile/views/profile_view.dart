import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/core/widget/custom_navbar.dart';
import 'package:grad/deaf/feauter/auth/presentation/views/change_password_view.dart';
import 'package:grad/deaf/feauter/friends/views/my_friends_view.dart';
import 'package:grad/deaf/feauter/profile/views/edit_profile.dart';
import 'package:grad/deaf/feauter/profile/views/profile_data_view.dart';
import 'package:grad/deaf/pages/select_voice.dart';

class ProfileView extends StatelessWidget {
  static const path = '/profile_view';

  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 180,
        backgroundColor: const Color(0xff0E0338),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(left: 6),
              child: Text(
                'Profile',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 50,
                    // backgroundImage:
                    //     AssetImage('assets/images/idea_main_pop-up-birthday-card.jpg'),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 6),
                    child: Column(
                      children: [
                        Text(
                          'Hello',
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                        Text(
                          'Dog jack',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 100),
                    child: IconButton(
                        onPressed: () {
                          GoRouter.of(context).push(ProfileDataView.path);
                        },
                        icon: const Icon(
                          Icons.edit_square,
                          size: 32,
                          color: Color(0xff710397),
                        )),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.all(32),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all()),
                        child: IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.dark_mode_outlined,
                            size: 30,
                          ),
                        ),
                      ),
                      const Text(
                        'Dark mode',
                      )
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.all(32),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all()),
                        child: IconButton(
                          onPressed: () {
                            GoRouter.of(context).push(EnterProfileView.path);
                          },
                          icon: const Icon(
                            Icons.edit_square,
                            size: 30,
                          ),
                        ),
                      ),
                      const Text(
                        'Profile edit',
                      )
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.all(32),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all()),
                        child: IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) {
                                return const SelectVoice();
                              }),
                            );
                          },
                          icon: const Icon(
                            Icons.select_all_outlined,
                            size: 30,
                          ),
                        ),
                      ),
                      const Text(
                        'Select voices',
                      )
                    ],
                  )
                ],
              ),
              const Divider(
                color: Colors.grey,
                thickness: 6,
              ),
              Container(
                margin: const EdgeInsets.only(left: 16),
                child: const Text(
                  'Message',
                  style: TextStyle(fontSize: 32),
                ),
              ),
              const Divider(
                color: Colors.grey,
                thickness: 2,
              ),
              InkWell(
                onTap: () {
                  GoRouter.of(context).push(MyFriendsView.path);
                },
                child: Container(
                  margin: const EdgeInsets.only(left: 16),
                  child: const Text(
                    'friends access',
                    style: TextStyle(fontSize: 32),
                  ),
                ),
              ),
              const Divider(
                color: Colors.grey,
                thickness: 2,
              ),
              Container(
                margin: const EdgeInsets.only(left: 16),
                child: const Text(
                  'Edit profile',
                  style: TextStyle(fontSize: 32),
                ),
              ),
              const Divider(
                color: Colors.grey,
                thickness: 6,
              ),
              InkWell(
                onTap: () {
                  GoRouter.of(context).push(ChangePasswordView.path);
                },
                child: Container(
                  margin: const EdgeInsets.only(left: 16),
                  child: const Text(
                    'change password',
                    style: TextStyle(fontSize: 32),
                  ),
                ),
              ),
              const Divider(
                color: Colors.grey,
                thickness: 2,
              ),
              InkWell(
                onTap: () {},
                child: Container(
                  margin: const EdgeInsets.only(left: 16),
                  child: const Text(
                    'log out',
                    style: TextStyle(fontSize: 32, color: Color(0xffF11B09)),
                  ),
                ),
              ),
              const Divider(
                color: Colors.grey,
                thickness: 2,
              ),
              const NavBarPerson(),
            ],
          ),
        ),
      ),
    );
  }
}
