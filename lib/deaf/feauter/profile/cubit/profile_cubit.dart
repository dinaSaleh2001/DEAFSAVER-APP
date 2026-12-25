import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:grad/core/models/profile_model.dart';
import 'package:grad/deaf/feauter/profile/data/profile_services.dart';
import 'package:image_picker/image_picker.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileServices profileServices;

  ProfileCubit({required this.profileServices}) : super(ProfileInitial());

  ProfileModel? profileModel;

  Future<void> getProfile({bool isForEdit = false}) async {
    emit(ProfileLoading());
    try {
      profileModel = await profileServices.getProfile();
      if (isForEdit && profileModel != null) {
        nameController.text = profileModel!.name ?? "";
        phoneController.text = profileModel!.phone ?? "";
        addressController.text = profileModel!.address ?? "";
      }
      emit(ProfileLoadingSuccess());
    } catch (e) {
      emit(ProfileLoadingFailed(message: e.toString()));
    }
  }

  Future<void> editProfile() async {
    emit(EditProfileLoading());
    try {
      if (profileModel == null) return;
      profileModel = profileModel!.copyWith(
        name: nameController.text,
        phone: phoneController.text,
        address: addressController.text,
      );
      await profileServices.editProfile(
        profileModel!,
        newImagePath: pickedImagePath,
      );
      emit(EditProfileLoadingSuccess());
    } catch (e) {
      emit(EditProfileLoadingFailed(message: e.toString()));
    }
  }

  // For edit profile
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();

  @override
  close() async {
    nameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    super.close();
  }

  String? pickedImagePath;

  Future<void> pickImage() async {
    final image = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (image == null) return;

    pickedImagePath = image.path;

    emit(PickImageSuccess(imagePath: pickedImagePath!));
  }

  void clearPickedImage() {
    pickedImagePath = null;
    emit(PickedImageRemoved());
  }
}
