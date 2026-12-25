part of 'friends_cubit.dart';

sealed class FriendsState {
  const FriendsState();
}

final class ProfileInitial extends FriendsState {}

class ProfileLogoutLoading extends FriendsState {}

class ProfileLogoutFailed extends FriendsState {
  final String message;

  const ProfileLogoutFailed({required this.message});
}

class SearchOnFriendsLoading extends FriendsState {}

class SearchOnFriendsSuccess extends FriendsState {}

class SearchOnFriendsFailed extends FriendsState {
  final String message;

  const SearchOnFriendsFailed({required this.message});
}

class SearchOnMyFriendsLoading extends FriendsState {}

class SearchOnMyFriendsSuccess extends FriendsState {}

class SearchOnMyFriendsFailed extends FriendsState {
  final String message;

  const SearchOnMyFriendsFailed({required this.message});
}

class SendFriendRequestLoading extends FriendsState {
  final String username;

  const SendFriendRequestLoading({required this.username});
}

class SendFriendRequestSuccess extends FriendsState {}

class SendFriendRequestFailed extends FriendsState {
  final String message;

  const SendFriendRequestFailed({required this.message});
}

class SelectedFriendsUpdatedState extends FriendsState {}

class GetMyFriendsLoading extends FriendsState {}

class GetMyFriendsSuccess extends FriendsState {}

class GetMyFriendsFailed extends FriendsState {
  final String message;

  const GetMyFriendsFailed({required this.message});
}

class GetMyAddFriendRequestLoading extends FriendsState {}

class GetMyAddFriendRequestSuccess extends FriendsState {}

class GetMyAddFriendRequestFailed extends FriendsState {
  final String message;

  const GetMyAddFriendRequestFailed({required this.message});
}


class ConfirmFriendRequestLoading extends FriendsState {
  final String username;

  const ConfirmFriendRequestLoading({required this.username});
}

class ConfirmFriendRequestSuccess extends FriendsState {}

class ConfirmFriendRequestFailed extends FriendsState {
  final String message;

  const ConfirmFriendRequestFailed({required this.message});
}


class RemoveFriendRequestLoading extends FriendsState {
  final String username;

  const RemoveFriendRequestLoading({required this.username});
}

class RemoveFriendRequestSuccess extends FriendsState {}

class RemoveFriendRequestFailed extends FriendsState {
  final String message;

  const RemoveFriendRequestFailed({required this.message});
}