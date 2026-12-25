import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/config/service_locator.dart';
import 'package:grad/constant.dart';
import 'package:grad/core/widget/custom_popup.dart';
import 'package:grad/deaf/feauter/featured/views/featured_view.dart';
import 'package:grad/deaf/feauter/friends/views/search_friends.dart';
import 'package:grad/deaf/feauter/profile/views/profile_data_view.dart';
import 'package:grad/deaf/pages/settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  int pageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      color: const Color(0xff949494),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            enableFeedback: false,
            onPressed: () {
              setState(() {
                pageIndex = 0;
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (BuildContext context) => const Setting(),
                  ),
                );
              });
            },
            icon: const Icon(
              Icons.person_outline,
              color: Colors.white,
              size: 35,
            ),
          ),
          IconButton(
            enableFeedback: false,
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (BuildContext context) => const FeaturedView(),
                ),
              );
            },
            icon: pageIndex == 0
                ? const Icon(
                    Icons.crisis_alert_rounded,
                    color: kPrimaryColor,
                    size: 35,
                  )
                : const Icon(
                    Icons.crisis_alert_rounded,
                    color: Colors.white,
                    size: 35,
                  ),
          ),
          IconButton(
            enableFeedback: false,
            onPressed: () {
              if (isVolunteer) {
                _showPopup(context);
                return;
              }
              GoRouter.of(context).push(SearchFriendView.path);
            },
            icon: const Icon(
              Icons.add_circle,
              color: Colors.white,
              size: 35,
            ),
          ),
          IconButton(
            enableFeedback: false,
            onPressed: () {
              GoRouter.of(context).push(ProfileDataView.path);
            },
            icon: const Icon(
              Icons.settings_outlined,
              color: Colors.white,
              size: 35,
            ),
          ),
        ],
      ),
    );
  }

  _showPopup(BuildContext context) {
    CustomPopup.show(
      context: context,
      message: "Sorry, you can't use this feature.",
      leftLabel: 'Ok',
      leftAction: () => GoRouter.of(context).pop(),
    );
  }

  bool get isVolunteer {
    final sharedValue = sl<SharedPreferences>();
    return sharedValue.getBool('isVolunteer') ?? false;
  }
}

class NavBarPerson extends StatefulWidget {
  const NavBarPerson({super.key});

  @override
  State<NavBarPerson> createState() => _NavBarPersonState();
}

class _NavBarPersonState extends State<NavBarPerson> {
  int pageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      color: const Color(0xff949494),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            enableFeedback: false,
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (BuildContext context) => const Setting(),
                ),
              );
            },
            icon: pageIndex == 0
                ? const Icon(
                    Icons.person,
                    color: kPrimaryColor,
                    size: 35,
                  )
                : const Icon(
                    Icons.person_3_outlined,
                    color: Colors.white,
                    size: 35,
                  ),
          ),
          IconButton(
            enableFeedback: false,
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (BuildContext context) => const FeaturedView(),
                ),
              );
            },
            icon: const Icon(
              Icons.crisis_alert_rounded,
              color: Colors.white,
              size: 35,
            ),
          ),
          IconButton(
            enableFeedback: false,
            onPressed: () {
              if (isVolunteer) {
                _showPopup(context);
                return;
              }
              GoRouter.of(context).push(SearchFriendView.path);
            },
            icon: const Icon(
              Icons.add_circle_outline,
              color: Colors.white,
              size: 35,
            ),
          ),
          IconButton(
            enableFeedback: false,
            onPressed: () {
              GoRouter.of(context).push(ProfileDataView.path);
            },
            icon: const Icon(
              Icons.settings_outlined,
              color: Colors.white,
              size: 35,
            ),
          ),
        ],
      ),
    );
  }

  _showPopup(BuildContext context) {
    CustomPopup.show(
      context: context,
      message: "Sorry, you can't use this feature.",
      leftLabel: 'Ok',
      leftAction: () => GoRouter.of(context).pop(),
    );
  }

  bool get isVolunteer {
    final sharedValue = sl<SharedPreferences>();
    return sharedValue.getBool('isVolunteer') ?? false;
  }
}

class NavBarAdd extends StatefulWidget {
  const NavBarAdd({super.key});

  @override
  State<NavBarAdd> createState() => _NavBarAddState();
}

class _NavBarAddState extends State<NavBarAdd> {
  int pageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      color: const Color(0xff949494),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            enableFeedback: false,
            onPressed: () {
              setState(() {
                pageIndex = 0;
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (BuildContext context) => const Setting(),
                  ),
                );
              });
            },
            icon: const Icon(
              Icons.person_outline,
              color: Colors.white,
              size: 35,
            ),
          ),
          IconButton(
            enableFeedback: false,
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (BuildContext context) => const FeaturedView(),
                ),
              );
            },
            icon: const Icon(
              Icons.crisis_alert_rounded,
              color: Colors.white,
              size: 35,
            ),
          ),
          IconButton(
            enableFeedback: false,
            onPressed: () {
              if (isVolunteer) {
                _showPopup(context);
                return;
              }
              GoRouter.of(context).push(SearchFriendView.path);
            },
            icon: pageIndex == 0
                ? const Icon(
                    Icons.add_circle,
                    color: kPrimaryColor,
                    size: 35,
                  )
                : const Icon(
                    Icons.add_circle_outline,
                    color: Colors.white,
                    size: 35,
                  ),
          ),
          IconButton(
            enableFeedback: false,
            onPressed: () {
              GoRouter.of(context).push(ProfileDataView.path);
            },
            icon: const Icon(
              Icons.settings_outlined,
              color: Colors.white,
              size: 35,
            ),
          ),
        ],
      ),
    );
  }

  _showPopup(BuildContext context) {
    CustomPopup.show(
      context: context,
      message: "Sorry, you can't use this feature.",
      leftLabel: 'Ok',
      leftAction: () => GoRouter.of(context).pop(),
    );
  }

  bool get isVolunteer {
    final sharedValue = sl<SharedPreferences>();
    return sharedValue.getBool('isVolunteer') ?? false;
  }
}

class NavBarsetting extends StatefulWidget {
  const NavBarsetting({super.key});

  @override
  State<NavBarsetting> createState() => _NavBarsettingState();
}

class _NavBarsettingState extends State<NavBarsetting> {
  int pageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      color: const Color(0xff949494),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            enableFeedback: false,
            onPressed: () {
              setState(() {
                pageIndex = 0;
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (BuildContext context) => const Setting(),
                  ),
                );
              });
            },
            icon: const Icon(
              Icons.person_outline,
              color: Colors.white,
              size: 35,
            ),
          ),
          IconButton(
            enableFeedback: false,
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (BuildContext context) => const FeaturedView(),
                ),
              );
            },
            icon: const Icon(
              Icons.crisis_alert_rounded,
              color: Colors.white,
              size: 35,
            ),
          ),
          IconButton(
            enableFeedback: false,
            onPressed: () {
              if (isVolunteer) {
                _showPopup(context);
                return;
              }
              GoRouter.of(context).push(SearchFriendView.path);
            },
            icon: const Icon(
              Icons.add_circle_outline,
              color: Colors.white,
              size: 35,
            ),
          ),
          IconButton(
            enableFeedback: false,
            onPressed: () {
              GoRouter.of(context).push(ProfileDataView.path);
            },
            icon: pageIndex == 0
                ? const Icon(
                    Icons.settings,
                    color: kPrimaryColor,
                    size: 35,
                  )
                : const Icon(
                    Icons.settings_outlined,
                    color: Colors.white,
                    size: 35,
                  ),
          ),
        ],
      ),
    );
  }

  _showPopup(BuildContext context) {
    CustomPopup.show(
      context: context,
      message: "Sorry, you can't use this feature.",
      leftLabel: 'Ok',
      leftAction: () => GoRouter.of(context).pop(),
    );
  }

  bool get isVolunteer {
    final sharedValue = sl<SharedPreferences>();
    return sharedValue.getBool('isVolunteer') ?? false;
  }
}
