import 'dart:convert';

import 'package:equatable/equatable.dart';

// Main Friend class
class FriendModel extends Equatable {
  final int id;
  final int userId;
  final String username;
  final String phone;
  final String? imageUrl;
  final String country;
  final bool isVolunteer;

  const FriendModel({
    required this.id,
    required this.userId,
    required this.username,
    required this.phone,
    this.imageUrl,
    required this.country,
    required this.isVolunteer,
  });

  // Factory constructor to create a Friend object from JSON
  factory FriendModel.fromJson(Map<String, dynamic> json) {
    return FriendModel(
      id: json['id'],
      userId: json['user_id'],
      username: json['username'],
      phone: json['phone'],
      imageUrl: json['image_url'],
      country: json['country'],
      isVolunteer: json['is_volunteer'] ?? false,
    );
  }

  // Method to convert a Friend object to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'username': username,
      'phone': phone,
      'image_url': imageUrl,
      'country': country,
      'is_volunteer': isVolunteer,
    };
  }

  @override
  List<Object?> get props => [id];
}

// Function to parse the JSON string into a List of Friend objects
List<FriendModel> parseFriends(String jsonString) {
  final List<dynamic> jsonData = jsonDecode(jsonString);
  return jsonData.map((json) => FriendModel.fromJson(json)).toList();
}

// Usage example
void main() {
  // The provided JSON string
  String jsonString =
      '[{"id": 1, "user_id": 1, "username": "friend1", "phone": "01000000000", "image_url": null, "country": "Egypt", "is_volunteer": true}, {"id": 21, "user_id": 21, "username": "friend21", "phone": "", "image_url": null, "country": "", "is_volunteer": true}, {"id": 23, "user_id": 23, "username": "friend23", "phone": "", "image_url": null, "country": "", "is_volunteer": false}, {"id": 25, "user_id": 25, "username": "friend25", "phone": "", "image_url": null, "country": "", "is_volunteer": false}]';

  // Parse the JSON string
  List<FriendModel> friends = parseFriends(jsonString);

  // Accessing the first friend's details
  FriendModel firstFriend = friends[0];
  print('ID: ${firstFriend.id}');
  print('Username: ${firstFriend.username}');
  print('Phone: ${firstFriend.phone}');
  print('Country: ${firstFriend.country}');
  print('Is Volunteer: ${firstFriend.isVolunteer}');
}
