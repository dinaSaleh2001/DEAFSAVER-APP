import 'package:flutter/material.dart';

class InternetConnectionScreen extends StatelessWidget {
  static const path = '/internet';
  const InternetConnectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/photo_2024-05-31_00-08-56.jpg'),
          const SizedBox(
            height: 30,
          ),
          const Text(
            'No Internet',
            style: TextStyle(color: Color(0xff0E0338), fontSize: 30),
          ),
          const Text(
            'Something wrong with your connection',
            style: TextStyle(color: Colors.grey, fontSize: 18),
          ),
          const Text(
            'please check and try again.',
            style: TextStyle(color: Colors.grey, fontSize: 18),
          )
        ],
      ),
    );
  }
}
