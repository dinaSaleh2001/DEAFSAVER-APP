import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/models/text_model.dart';
import 'widget/button_widget.dart';

class Start extends StatelessWidget {
  static const path = '/start';

  const Start({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage(
              'assets/images/photo_2023-12-06_03-17-21.jpg',
            ),
            colorFilter: ColorFilter.mode(
              Colors.grey.shade600.withOpacity(0.9),
              BlendMode.modulate,
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            const Padding(
              padding: EdgeInsets.only(left: 16, top: 460),
              child: Column(
                children: [
                  Text(
                    'Get Ready For                Your Journey!!',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 32,
                    ),
                  ),
                  Text(
                    'Lorem ipsum dolor sit amet.        consectetur adipiscing elit.',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            ButtonWidget(
                but: ButtonModel(
              onTap: () {
                GoRouter.of(context).go('/signup');
              },
              buttonRadius: 40,
              buttonText: 'Get Start',
              buttonColor: const Color(0xFF0E0338),
              textFontSize: 36,
              heightButton: 86,
              widthButton: 400,
            ))
          ],
        ),
      ),
    );
  }
}
