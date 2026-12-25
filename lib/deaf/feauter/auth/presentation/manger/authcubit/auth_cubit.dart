import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad/deaf/feauter/auth/data/auth_services.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthStates> {
  AuthCubit({
    required this.authServices,
  }) : super(AuthInitialState());

  final AuthServices authServices;

  Future<void> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String confirmPassword,
    required bool isVolunteer,
  }) async {
    emit(RegisterLoadingState());

    try {
      await authServices.register(
        firstName: firstName,
        lastName: lastName,
        email: email,
        password: password,
        confirmPassword: confirmPassword, isVolunteer: isVolunteer,
      );

      emit(RegisterSuccessState());
    } catch (e) {
      debugPrint(e.toString());
      emit(FailedToRegisterState());
    }
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(LoginLoadingState());
    try {
      await authServices.login(email: email, password: password);

      emit(LoginSuccessState());
    } catch (e) {
      debugPrint(e.toString());
      emit(FailedToLoginState());
    }
  }

  Future<void> resetPassword({
    required String email,
  }) async {
    emit(ResetPasswordLoadingState());
    try {
      await authServices.resetPassword(email: email);

      emit(ResetPasswordSuccessState());
    } catch (e) {
      debugPrint(e.toString());
      emit(FailedToResetPasswordState(message: e.toString()));
    }
  }

  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    emit(ChangePasswordLoadingState());
    try {
      await authServices.changePassword(
          oldPassword: oldPassword,
          newPassword: newPassword,
          confirmPassword: confirmPassword);

      emit(ChangePasswordSuccessState());
    } catch (e) {
      debugPrint(e.toString());
      emit(FailedToChangePasswordState(message: e.toString()));
    }
  }


  Future<void> logout() async {
    emit(LogoutLoadingState());
    try {
      await authServices.logout();
      emit(LogoutSuccessState());
    } catch (e) {
      debugPrint(e.toString());
      emit(FailedToLogoutState(message: e.toString()));
    }
  }

  /*void login({required String email, required String password}) async {
    emit(LoginLoadingState());
    try {
      Response response = await http.post(
        Uri.parse('https://deafsaver.pythonanywhere.com/accounts/api/login/'),
        body: {
          'email': email,
          'password': password,
        },
        //  headers: {'Content-Type': 'application/json'},
      );

      var data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        debugPrint("success to login,data is : $data");
        emit(LoginSuccessState());
      } else {
        debugPrint("faild to login,reason is : ${data['message']}");
        emit(FailedToLoginState(
          message: data['message'],
        ));
      }
    } catch (e) {
      emit(FailedToLoginState(
        message: e.toString(),
      ));
      print(e);
    }
  }*/
/*
  void login({required String email, required String password}) async {
    emit(LoginLoadingState());
    try {
      Response response = await http.post(
        Uri.parse('https://deafsaver.pythonanywhere.com/accounts/api/login/'),
        body: {
          'email': email,
          'password': password,
        },
        // headers: {'Content-Type': 'application/json'},
      );

      var data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        debugPrint("Success to login, data is : $data");
        emit(LoginSuccessState());
      } else {
        debugPrint("Failed to login, reason is : ${data['message']}");
        emit(FailedToLoginState(
          message: data['message'],
        ));
      }
    } catch (e) {
      emit(FailedToLoginState(
        message: e.toString(),
      ));
      print(e);
    }
  }
}
*/
}
