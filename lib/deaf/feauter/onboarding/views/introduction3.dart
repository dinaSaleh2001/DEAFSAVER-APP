import 'package:flutter/material.dart';
import 'package:grad/deaf/feauter/onboarding/views/get_start.dart';

class Introduction3Screen extends StatelessWidget {
  static const path = '/introduction3';
  const Introduction3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 64),
            child: Image.asset('assets/images/photo_2023-12-20_14-53-52.jpg'),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 80),
            child: Text(
              'Emergency Assistance',
              style: TextStyle(
                  color: Color(0xff0E0338),
                  fontSize: 24,
                  fontWeight: FontWeight.bold),
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(left: 16),
            child: Text(
              'In case of emergencies, our app provides direct access to emergency services with visual alerts and instant messaging.',
              style: TextStyle(fontSize: 18, color: Colors.grey),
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
                    return const Start();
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
