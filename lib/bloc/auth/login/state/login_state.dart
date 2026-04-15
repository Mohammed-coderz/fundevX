import '../model/login_response_model.dart';

abstract class LoginState {}

class LoginInitialState extends LoginState {}

class LoginLoadingState extends LoginState {}

class LoginLoadedState extends LoginState {
  final LoginResponseModel response;

  LoginLoadedState(this.response);
}

class LoginErrorState extends LoginState {
  final String message;

  LoginErrorState(this.message);
}