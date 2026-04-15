import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import '../model/login_response_model.dart';
import '../state/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitialState());

  Future<void> login({
    required String phone,
    required String password,
  }) async {
    final Uri url = Uri.parse(
      'https://5c1d-176-29-209-123.ngrok-free.app/ECOMMERCE/auth/login.php',
    );

    emit(LoginLoadingState());

    try {
      final response = await http.post(
        url,
        // headers: {
        //   'Content-Type': 'application/json',
        //   'Accept': 'application/json',
        // },
        body: jsonEncode({
          'phone': phone,
          'password': password,
        }),
      );

      print('Login Status Code: ${response.statusCode}');
      print('Login Response Body: ${response.body}');

      final decodedJson = jsonDecode(response.body);
      final loginResponse = LoginResponseModel.fromJson(decodedJson);

      if (response.statusCode == 200 && loginResponse.status) {
        if (loginResponse.data != null) {
          emit(LoginLoadedState(loginResponse));
        } else {
          emit(LoginErrorState('No data returned from server'));
        }
      } else {
        emit(LoginErrorState(loginResponse.message));
      }
    } catch (e) {
      emit(LoginErrorState('Something went wrong: $e'));
    }
  }
}