import 'package:grad/core/api/dio_consumer.dart';
import 'package:grad/core/utils/app_endpoints.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthServices {
  final DioConsumer dioConsumer;
  final SharedPreferences sharedPreferences;

  const AuthServices({
    required this.dioConsumer,
    required this.sharedPreferences,
  });

  Future<void> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String confirmPassword,
    required bool isVolunteer,
  }) async {

    await dioConsumer.post(
      endpoint: AppEndpoints.register,
      data: {
        'first_name': firstName,
        'last_name': lastName,
        'email': email,
        'password': password,
        'password2': confirmPassword,
        'is_volunteer': isVolunteer,
      },
    );
  await  sharedPreferences.setBool("isVolunteer",isVolunteer);
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    final res=await dioConsumer.post(
      endpoint: AppEndpoints.login,
      data: {
        "email": email,
        "password": password,
      },
    );

    final token = res.data["token"];

    await sharedPreferences.setString("token", token);
    await sharedPreferences.setString("email", email);

  }

  Future<void> resetPassword({
    required String email,
  }) async {
    await dioConsumer.post(
      endpoint: AppEndpoints.resetPassword,
      data: {
        "email": email,
      },
    );
  }

  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    final email = sharedPreferences.getString("email") ?? "";
    if (email.isEmpty) return;

    final name = email.split("@").first;

    final path = AppEndpoints.changePassword(name);

    await dioConsumer.post(
      endpoint: "$path/",
      data: {
        "old_password": oldPassword,
        "password": newPassword,
        "password_confirmation": confirmPassword,
      },
    );

    await dioConsumer.get(
      endpoint: AppEndpoints.logout,
    );
  }

  Future<void> logout() async {
     dioConsumer.get(
      endpoint: AppEndpoints.logout,
    );
    await sharedPreferences.remove("token");
    await sharedPreferences.remove("email");
  }
}
