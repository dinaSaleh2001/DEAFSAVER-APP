import 'package:grad/core/api/dio_consumer.dart';
import 'package:grad/core/firebase/firebase_database_helper.dart';
import 'package:grad/core/models/friend_model.dart';
import 'package:grad/core/utils/app_endpoints.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FriendsServices {
  final DioConsumer dioConsumer;
  final SharedPreferences sharedPreferences;

  const FriendsServices({
    required this.dioConsumer,
    required this.sharedPreferences,
  });

  Future<void> logout() async {
    // await dioConsumer.post(
    //   endpoint: 'logout',
    // );
  }
  Future<String> getFcmToken(String userName) async {
    final json= await FireBaseDataBaseHelper.get(path: "users/$userName");
    return json?['fcmToken']??"";
  }
  Future<List<FriendModel>> searchOnFriends(String name) async {
    final res = await dioConsumer.get(
      endpoint: AppEndpoints.searchOnFriends(name),
    );

    final friends = List<FriendModel>.from(
      res.data.map((e) => FriendModel.fromJson(e)),
    );

    return friends.toList();
  }

  Future<List<FriendModel>> getMyFriends() async {
    final email = sharedPreferences.getString("email") ?? "";
    if (email.isEmpty) return [];

    final name = email.split("@").first;

    final res = await dioConsumer.get(
      endpoint: AppEndpoints.getMyFriends(name),
    );

    final friends = List<FriendModel>.from(
      res.data.map((e) => FriendModel.fromJson(e)),
    );

    return friends.toList();
  }

  Future<void> sendFriendRequest(String name) async {
    final path = AppEndpoints.sendFriendRequest(name);
    await dioConsumer.get(endpoint: path);
  }

  Future<List<FriendModel>> getAddFriendRequests() async {
    final email = sharedPreferences.getString("email") ?? "";
    if (email.isEmpty) return [];

    final name = email.split("@").first;

    final res = await dioConsumer.get(
      endpoint: AppEndpoints.showFriendRequests(name),
    );

    final friends = List<FriendModel>.from(
      res.data.map((e) => FriendModel.fromJson(e)),
    );

    return friends.toList();
  }

  Future<void> confirmFriendRequest(String name) async {
    final path = AppEndpoints.confirmFriendRequest(name);
    await dioConsumer.get(endpoint: path);
  }

  Future<void> removeFriendRequest(String name) async {
    final path = AppEndpoints.removeFriendRequest(name);
    await dioConsumer.get(endpoint: path);
  }
}
