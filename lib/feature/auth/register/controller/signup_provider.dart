import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../../../core/constant/api_const.dart';
import '../../../../screens/login_screen.dart';
import '../../login/view/login_screen.dart';

class SignupProvider extends ChangeNotifier {
  bool isLoading = false;
  final url = Uri.parse(ApiConst.register);

  Future signup({
    required BuildContext context,
    required String username,
    required String email,
    required String phone,
    required String password,
}) async {
      isLoading = true;
      notifyListeners();
    try {
      final response = await http.post(
        url,
        body: jsonEncode({
          "username": username,
          "email": email,
          "phone": phone,
          "password": password,
        }),
      );
      final data = jsonDecode(response.body);
      print(data);
      if (response.statusCode == 201) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("success")));
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
      } else if (response.statusCode == 409) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("conflict")));
      } else if (response.statusCode == 400) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("bad req")));
      } else if (response.statusCode == 500) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("something went wrong")));
      }
    } catch (error) {
      print("Exception $error");
    } finally {
        isLoading = false;
        notifyListeners();
    }
  }
}
