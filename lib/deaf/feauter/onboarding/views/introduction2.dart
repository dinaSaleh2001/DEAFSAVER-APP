import 'package:flutter/material.dart';
import 'package:grad/deaf/feauter/onboarding/views/get_start.dart';
import 'package:grad/deaf/feauter/onboarding/views/introduction3.dart';

class Introduction2Screen extends StatelessWidget {
  static const path = '/introduction2';
  const Introduction2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 64),
            child: Image.asset('assets/images/photo_2023-12-20_14-51-54.jpg'),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 80),
            child: Text(
              'Stay Connected',
              style: TextStyle(
                  color: Color(0xff0E0338),
                  fontSize: 32,
                  fontWeight: FontWeight.bold),
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(left: 16),
            child: Text(
              'Use our intuitive sign language translator and instant messaging features to communicate effortlessly with friends, family, and colleagues.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ),
          const Spacer(
            flex: 1,
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff0E0338),
                minimumSize: const Size(250, 64),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (BuildContext context) {
                    return const Introduction3Screen();
                  }),
                );
              },
              child: const Text(
                'continue',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 32),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                minimumSize: const Size(250, 64),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (BuildContext context) {
                    return const Start();
                  }),
                );
              },
              child: const Text(
                'skip',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff0E0338),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
