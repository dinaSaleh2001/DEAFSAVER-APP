import 'package:flutter/material.dart';
import 'package:grad/constant.dart';
import 'package:grad/core/utils/text_style.dart';
import 'package:grad/core/widget/custom_appBar.dart';
import 'package:grad/core/widget/custom_button.dart';

class EmailVertification extends StatelessWidget {
  const EmailVertification({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Column(
          children: [
            Container(
              decoration: const BoxDecoration(
                shape: BoxShape.rectangle,
                color: kPrimaryColor,
              ),
              height: 200,
              width: MediaQuery.of(context).size.width,
              child: Column(
                children: [
                  const CustomAppBar(
                    text: 'Back',
                    colorIcon: KWhiteColor,
                    colorText: KWhiteColor,
                    sizefont: 24,
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  Text(
                    'Email Verification',
                    style: styles.textStyle24.copyWith(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700,
                        color: KWhiteColor),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 85,
            ),
            Center(
              child: Text(
                'Cheek Your Email',
                style: styles.textStyle24.copyWith(
                  fontFamily: 'Poppins',
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child:
                  Text('To change your password you should cheek your email.  ',
                      style: styles.textStyle16.copyWith(
                        fontWeight: FontWeight.w500,
                        color: const Color(0xff0e033880).withOpacity(0.5),
                      )),
            ),
            CustomButton(
              onPressed: () {},
              text: 'Go To Email',
            ),
            /*    Padding(
              padding: const EdgeInsets.only(top: 32),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  primary: Color(0xff0E0338),
                  minimumSize: const Size(1200, 70),
                ),
                onPressed: () {},
                child: const Text(
                  'Go To Email',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          */
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'if you don’t receive link! ',
                  style: styles.textStyle16.copyWith(
                      fontWeight: FontWeight.w500,
                      color: const Color(0xff0e033880).withOpacity(0.5)),
                ),
                GestureDetector(
                    onTap: () {
                      print('Mohamed');
                    },
                    child: TextButton(
                      child: Text(
                        ' Resend',
                        style: styles.textStyle16.copyWith(
                          fontWeight: FontWeight.w500,
                          color: kPrimaryColor,
                          decoration: TextDecoration.underline,
                          decorationThickness: 2,
                        ),
                      ),
                      onPressed: () {},
                    )),
              ],
            ),
            const Divider(
              color: Color(0xff0E0338),
              indent: 860,
              endIndent: 590,
            ),
          ],
        ),
      ),
    );
  }
}
