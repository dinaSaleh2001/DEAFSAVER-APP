import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/core/api/dio_consumer.dart';
import 'package:grad/core/firebase/firebase_database_helper.dart';
import 'package:grad/core/models/profile_model.dart';
import 'package:grad/core/notifications/firebase_notification.dart';
import 'package:grad/core/utils/app_endpoints.dart';
import 'package:grad/deaf/feauter/auth/presentation/manger/authcubit/auth_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileServices {
  final DioConsumer dioConsumer;
  final SharedPreferences sharedPreferences;

  const ProfileServices({
    required this.dioConsumer,
    required this.sharedPreferences,
  });

  Future<ProfileModel?> getProfile([BuildContext? context]) async {
    try {
      final email = sharedPreferences.getString("email") ?? "";
      if (email.isEmpty) return null;

      final name = email.split("@").first;

      final res = await dioConsumer.get(
        endpoint: AppEndpoints.getProfile(name),
      );

      final data = res.data;
      ProfileModel profile = ProfileModel.fromJson(data);
      profile = profile.copyWith(email: email, name: name);

      if (profile.isVolunteer != null) {
        await sharedPreferences.setBool("isVolunteer", profile.isVolunteer!);
      }

      await updateFcmToken(profile.name ?? "");
      return profile;
    } catch (e) {
      if (context != null) {
        await sharedPreferences.remove("email");
        GoRouter.of(context).go('/loginview');
      }
    }
    return null;
  }

  Future<void> updateFcmToken(String userName) async {
    FireBaseDataBaseHelper.set(path: "users/$userName", data: {
      "userName": userName,
      "fcmToken": await FirebaseNotifications.token()
    });
  }

  Future<String> getFcmToken(String userName) async {
    final json = await FireBaseDataBaseHelper.get(path: "path/$userName");
    return json?['fcmToken'] ?? "";
  }

  Future<void> editProfile(
    ProfileModel profile, {
    String? newImagePath,
  }) async {
    final email = sharedPreferences.getString("email") ?? "";
    if (email.isEmpty) return;

    final name = email.split("@").first;
    MultipartFile? image;
    if (newImagePath != null) {
      image = await MultipartFile.fromFile(newImagePath);
    }

    final formData = FormData.fromMap(
      profile.toJson()..addAll({"image": image}),
    );

    await dioConsumer.put(
      endpoint: AppEndpoints.editProfile(name),
      formData: formData,
      // data: profile.toJson(),
    );
  }
}
