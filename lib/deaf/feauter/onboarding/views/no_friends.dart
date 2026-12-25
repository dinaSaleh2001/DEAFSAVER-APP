import 'package:flutter/material.dart';

class NoFriends extends StatelessWidget {
  const NoFriends({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        title: const Padding(
          padding: EdgeInsets.only(left: 300),
          child: CircleAvatar(
            backgroundImage:
                AssetImage('assets/images/photo_2023-12-20_16-32-49.jpg'),
            radius: 30,
          ),
        ),
      ),
      body: Column(
        children: [
          Row(
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'All friends',
                  style: TextStyle(
                    color: Color(0xff0E0338),
                    fontSize: 24,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 120),
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff0E0338),
                        minimumSize: const Size(5, 30)),
                    onPressed: () {},
                    child: const Text(
                      '+ ADD MORE',
                      style: TextStyle(color: Colors.white),
                    )),
              ),
            ],
          ),
          const Divider(
            thickness: 2,
          ),
          const SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              decoration: InputDecoration(
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                prefixIcon: const Icon(
                  Icons.search,
                  size: 32,
                  color: Color(0xff0E0338),
                ),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(1000)),
                hintText: 'search by names',
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Image.asset('assets/images/photo_2024-05-31_00-09-09.jpg'),
          ),
          const Text(
            'No Friends',
            style: TextStyle(color: Color(0xff0E0338), fontSize: 32),
          ),
          const Text(
            'You don’t have friends ,to add friends you ',
            style: TextStyle(color: Colors.grey, fontSize: 18),
          ),
          const Text(
            'can enter their user name and add.',
            style: TextStyle(color: Colors.grey, fontSize: 18),
          ),
        ],
      ),
    );
  }
}
