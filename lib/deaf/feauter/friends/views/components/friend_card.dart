import 'package:flutter/material.dart';
import 'package:grad/core/models/friend_model.dart';
import 'package:grad/deaf/feauter/friends/views/components/send_friend_request_btn.dart';

import 'friend_image_section.dart';

class FriendCard extends StatelessWidget {
  const FriendCard({
    super.key,
    required this.friendModel,
  });

  final FriendModel friendModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        // color: Colors.grey[100],
      ),
      child: Row(
        children: [
          const SizedBox(width: 15),
          FriendImageSection(
            imageUrl: friendModel.imageUrl??"",
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              friendModel.username,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SendFriendRequestBtn(friendModel: friendModel),
          const SizedBox(width: 15),
        ],
      ),
    );
  }
}
