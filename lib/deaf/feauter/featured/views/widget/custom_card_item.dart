// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/config/service_locator.dart';
import 'package:grad/core/widget/custom_popup.dart';
import 'package:grad/deaf/feauter/featured/views/widget/custom_card.dart';
import 'package:grad/deaf/feauter/friends/views/my_friends_view.dart';
import 'package:grad/deaf/pages/select_voice.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CustomCardsItem extends StatelessWidget {
  const CustomCardsItem({super.key});

  _showPopup(BuildContext context) {
    CustomPopup.show(
      context: context,
      message: "Sorry, you can't use this feature.",
      leftLabel: 'Ok',
      leftAction: () => GoRouter.of(context).pop(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 49),
      child: Column(
        children: [
          CustomCard(
            onTap: () {
              if (isVolunteer) {
                _showPopup(context);
                return;
              }
              GoRouter.of(context).push('/transformationview');
            },
            title: 'Transformation',
            text1: 'TEXT',
            text2: 'VOICE',
            subTitle:
                'Convert text to voice, voice to text, and translate seamlessly.',
            icons: 'assets/images/text-to-voice-EkM.png',
            color: Color(0xffE2D3FA),
          ),
          CustomCard(
            onTap: () {
              if (isVolunteer) {
                _showPopup(context);
                return;
              }
              GoRouter.of(context).push(MyFriendsView.path);
            },
            title: 'GPS',
            text1: 'DEAF',
            text2: 'FRIEND',
            subTitle: ' Locate and connect with friends effortlessly.',
            icons: 'assets/images/location--83o.png',
            color: Color(0xffB2DCE9),
          ),
          CustomCard(
            onTap: () {
              if (isVolunteer) {
                _showPopup(context);
                return;
              }
              //SelectVoice
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) {
                  return SelectVoice();
                }),
              );
            },
            title: 'Classification',
            text1: 'ON',
            text2: 'OFF',
            subTitle: 'Classify your Sounds around you  efficiently.',
            icons: 'assets/images/location--83o.png',
            color: Color(0xffD95CC5),
          ),
        ],
      ),
    );
  }

  bool get isVolunteer {
    final sharedValue = sl<SharedPreferences>();
    return sharedValue.getBool('isVolunteer') ?? false;
  }
}
