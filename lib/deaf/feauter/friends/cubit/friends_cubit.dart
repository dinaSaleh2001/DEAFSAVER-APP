import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:grad/core/models/friend_model.dart';
import 'package:grad/core/notifications/firebase_notification.dart';
import 'package:grad/core/utils/location_helper.dart';
import 'package:grad/deaf/feauter/friends/data/friends_services.dart';

part 'friends_state.dart';

class FriendsCubit extends Cubit<FriendsState> {
  FriendsCubit({required this.friendsServices}) : super(ProfileInitial()) {
    _initListener();
  }

  _initListener() {
    searchOnMyFriendsController.addListener(() {
      searchOnMyFriends(searchOnMyFriendsController.text);
    });
  }

  final FriendsServices friendsServices;

  List<FriendModel> friends = [];
  List<FriendModel> myFriends = [];
  List<FriendModel> myAddFriendRequests = [];
  List<FriendModel> searchOnMyFriendsResult = [];

  List<int> get myAddFriendRequestIds =>
      myAddFriendRequests.map((e) => e.id).toList();

  List<int> get myFriendIds => myFriends.map((e) => e.id).toList();

  Future<void> searchOnFriends(String name) async {
    emit(SearchOnFriendsLoading());
    try {
      friends = await friendsServices.searchOnFriends(name);
      emit(SearchOnFriendsSuccess());
    } catch (e) {
      emit(SearchOnFriendsFailed(message: e.toString()));
    }
  }

  final searchOnMyFriendsController = TextEditingController();

  bool get isSearchEnable {
    return searchOnMyFriendsController.text.isNotEmpty;
  }

  Future<void> searchOnMyFriends(String name) async {
    emit(SearchOnMyFriendsLoading());
    try {
      searchOnMyFriendsResult = myFriends
          .where(
            (e) =>
                e.username.contains(name.toLowerCase()) ||
                name.contains(e.username.toLowerCase()),
          )
          .toList();
      emit(SearchOnMyFriendsSuccess());
    } catch (e) {
      emit(SearchOnMyFriendsFailed(message: e.toString()));
    }
  }

  Future<void> getMyFriends() async {
    emit(GetMyFriendsLoading());
    try {
      myFriends = await friendsServices.getMyFriends();
      emit(GetMyFriendsSuccess());
    } catch (e) {
      emit(GetMyFriendsFailed(message: e.toString()));
    }
  }

  Future<void> getMyAddFriendRequests() async {
    emit(GetMyAddFriendRequestLoading());
    try {
      myAddFriendRequests = await friendsServices.getAddFriendRequests();
      emit(GetMyAddFriendRequestSuccess());
    } catch (e) {
      emit(GetMyAddFriendRequestFailed(message: e.toString()));
    }
  }

  Future<void> sendFriendRequest(FriendModel friend) async {
    final friendName = friend.username;
    emit(SendFriendRequestLoading(username: friendName));
    try {
      await friendsServices.sendFriendRequest(friendName);
      myAddFriendRequests.add(friend);
      emit(SendFriendRequestSuccess());
    } catch (e) {
      emit(SendFriendRequestFailed(message: e.toString()));
    }
  }

  List<int> selectedFriendsIds = [];

  selectFriend(int id) {
    selectedFriendsIds.add(id);
    emit(SelectedFriendsUpdatedState());
  }

  unselectFriend(int id) {
    selectedFriendsIds.remove(id);
    emit(SelectedFriendsUpdatedState());
  }

  sendNotificationToFriends() async {
    final location = await LocationHelper.getCurrentPosition();
    final userNames = selectedFriendsIds
        .map<String>((e) => myFriends.firstWhere((el) => el.id == e).username)
        .toList();
    List<String> tokens = [];
    for (var e in userNames) {
      tokens.add(await friendsServices.getFcmToken(e));
    }
    print("tokens");
    print(tokens);
    FirebaseNotifications.sendUsersNotification(
        registrationIds: tokens,
        title: "Location",
        body: "${location?.latitude ?? ""} , ${location?.longitude ?? ""}",
        jsonData: {
          "lat": location?.latitude.toString() ?? "",
          "lng": location?.longitude.toString() ?? "",
        });
  }

  Future<void> confirmFriendRequest(FriendModel friend) async {
    final friendName = friend.username;
    emit(ConfirmFriendRequestLoading(username: friendName));
    try {
      await friendsServices.confirmFriendRequest(friendName);
      myFriends.add(friend);
      myAddFriendRequests.remove(friend);
      emit(ConfirmFriendRequestSuccess());
    } catch (e) {
      emit(ConfirmFriendRequestFailed(message: e.toString()));
    }
  }

  Future<void> removeFriendRequest(FriendModel friend) async {
    final friendName = friend.username;
    emit(RemoveFriendRequestLoading(username: friendName));
    try {
      await friendsServices.removeFriendRequest(friendName);
      myAddFriendRequests.remove(friend);
      emit(RemoveFriendRequestSuccess());
    } catch (e) {
      emit(RemoveFriendRequestFailed(message: e.toString()));
    }
  }

  @override
  Future<void> close() {
    searchOnMyFriendsController.dispose();
    return super.close();
  }
}
