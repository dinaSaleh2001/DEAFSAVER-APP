import 'package:flutter/material.dart';

class Choose extends StatelessWidget {
  static const path = '/choose';

  const Choose({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/photo_2024-05-31_02-43-51.jpg',
            ),
            const SizedBox(
              height: 20,
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff0E0338),
                minimumSize: const Size(350, 50),
              ),
              onPressed: () {},
              child: const Text(
                'I need  assistance',
                style: TextStyle(
                  fontSize: 28,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff0E0338),
                minimumSize: const Size(350, 50),
              ),
              onPressed: () {},
              child: const Text(
                'I’d like to volunteer',
                style: TextStyle(
                  fontSize: 28,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
