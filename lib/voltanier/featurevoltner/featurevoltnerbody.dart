import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grad/constant.dart';
import 'package:grad/core/widget/custom_navbar.dart';
import 'package:grad/voltanier/featurevoltner/custom_card.dart';

class FeatureVoltnerBody extends StatelessWidget {
  const FeatureVoltnerBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 17,
            vertical: 13,
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  style: TextStyle(height: 0.9.h),
                  decoration: InputDecoration(
                      fillColor: const Color(0xffD9D9D9),
                      filled: true,
                      enabledBorder: buildOutlineInputBorder(),
                      focusedBorder: buildOutlineInputBorder(),
                      hintText: 'Search',
                      prefixIcon: IconButton(
                        color: kPrimaryColor,
                        onPressed: () {},
                        icon: const Icon(
                          Icons.search,
                          size: 30,
                        ),
                      )),
                ),
                SizedBox(
                  //height: 10,
                  height: 17.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        //  conditn(),
                        /* Text(
            
                      'Hi, $firstname',
                      style: styles.textStyle24,
                    ),*/
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.01,
                        ),
                        Image.asset(
                          'assets/images/handwaving-ukq.png',
                          width: 26.3.w,
                          height: 26.99.h,
                        ),
                      ],
                    ),
                    const CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage(
                        'assets/images/ellipse-3-bg-8tD.png',
                      ),
                    )
                  ],
                ),
                Stack(
                  children: [
                    CustomVolunteerCard(
                      onTap: () {
                        //GoRouter.of(context).push('/transformationview');
                        AwesomeDialog(
                          context: context,
                          dialogType: DialogType.infoReverse,
                          animType: AnimType.rightSlide,
                          title: 'Not Vaild',
                          desc: 'You don\'t access.............',
                        ).show();
                      },
                      title: 'Transformation',
                      text1: 'TEXT',
                      text2: 'VOICE',
                      subTitle: 'Text to voice , Voice to\n text , translation',
                      icons: 'assets/images/text-to-voice-EkM.png',
                      color: const Color(0xffE2D3FA),
                    ),
                    GestureDetector(
                      onTap: () {
                        AwesomeDialog(
                          context: context,
                          dialogType: DialogType.warning,
                          animType: AnimType.rightSlide,
                          title: 'Not Vaild',
                          desc: 'You don\'t access.............',
                        ).show();
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(top: 15),
                        child: Container(
                          width: MediaQuery.of(context).size.width,
                          // height: 400.h,
                          height: 191.h,
                          decoration: BoxDecoration(
                              color: Colors.grey.withOpacity(0.5)),
                        ),
                      ),
                    ),
                    const Positioned(
                      right: 2,
                      top: 10,
                      child: Icon(
                        Icons.lock,
                        size: 40,
                      ),
                    ),
                  ],
                ),
                CustomVolunteerCard(
                  onTap: () {
                    // GoRouter.of(context).push(MyFriendsView.path);
                  },
                  title: 'GPS',
                  text1: 'DEAF',
                  text2: 'FRIEND',
                  subTitle: 'Lorem ipsum dolor sit\n amet, adipiscing elit.',
                  icons: 'assets/images/location--83o.png',
                  color: const Color(0xffB2DCE9),
                ),
                CustomVolunteerCard(
                  onTap: () {
                    //SelectVoice
                    /* Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) {
                        return SelectVoice();
                      }),
                    );*/
                  },
                  title: 'Classification',
                  text1: 'ON',
                  text2: 'OFF',
                  subTitle: 'Lorem ipsum dolor sit\n amet, adipiscing elit.',
                  icons: 'assets/images/location--83o.png',
                  color: const Color(0xffD95CC5),
                ),
              ],
            ),
          ),
        ),
        Positioned(
            width: MediaQuery.of(context).size.width,
            bottom: 0,
            child: const NavBar())
      ],
    );
  }

  OutlineInputBorder buildOutlineInputBorder() {
    return OutlineInputBorder(
      borderSide: const BorderSide(
        color: kPrimaryColor,
      ),
      borderRadius: BorderRadius.circular(50),
    );
  }
}
