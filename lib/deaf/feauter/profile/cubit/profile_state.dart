part of 'profile_cubit.dart';

abstract class ProfileState {
  const ProfileState();
}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoadingSuccess extends ProfileState {}

class ProfileLoadingFailed extends ProfileState {
  final String message;

  ProfileLoadingFailed({required this.message});
}

class EditProfileLoading extends ProfileState {}

class EditProfileLoadingSuccess extends ProfileState {}

class EditProfileLoadingFailed extends ProfileState {
  final String message;

  EditProfileLoadingFailed({required this.message});
}

class PickImageSuccess extends ProfileState {
  final String imagePath;

  PickImageSuccess({required this.imagePath});
}

class PickedImageRemoved extends ProfileState {}