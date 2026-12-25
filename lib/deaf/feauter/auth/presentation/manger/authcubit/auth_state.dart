part of 'auth_cubit.dart';

abstract class AuthStates {}

class AuthInitialState extends AuthStates {}

class RegisterLoadingState extends AuthStates {}

class RegisterSuccessState extends AuthStates {}

class FailedToRegisterState extends AuthStates {}

class LoginLoadingState extends AuthStates {}

class LoginSuccessState extends AuthStates {}

class FailedToLoginState extends AuthStates {}

class ResetPasswordLoadingState extends AuthStates {}

class ResetPasswordSuccessState extends AuthStates {}

class FailedToResetPasswordState extends AuthStates {
  final String message;

  FailedToResetPasswordState({
    required this.message,
  });
}


class ChangePasswordLoadingState extends AuthStates {}

class ChangePasswordSuccessState extends AuthStates {}

class FailedToChangePasswordState extends AuthStates {
  final String message;

  FailedToChangePasswordState({
    required this.message,
  });
}

class LogoutLoadingState extends AuthStates {}

class LogoutSuccessState extends AuthStates {}

class FailedToLogoutState extends AuthStates {
  final String message;

  FailedToLogoutState({
    required this.message,
  });
}