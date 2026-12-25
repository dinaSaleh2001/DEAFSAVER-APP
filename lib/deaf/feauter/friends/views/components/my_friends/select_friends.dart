import 'package:flutter/material.dart';

import '../../../../../../core/models/friend_model.dart';
import '../friend_image_section.dart';
import 'select_friend_checkbox.dart';

class SelectFriends extends StatelessWidget {
  final bool value;
  final FriendModel model;

  const SelectFriends({
    super.key,
    this.value = false,
    required this.model,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SelectFriendCheckbox(
            model: model,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: FriendImageSection(
              imageUrl: model.imageUrl ?? "",
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Text(model.username),
          ),
        ],
      ),
    );
  }
}
