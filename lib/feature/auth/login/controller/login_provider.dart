import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fundev_x/screens/my_home_page.dart';
import 'package:http/http.dart' as http;

import '../../../../core/constant/api_const.dart';

class LoginProvider extends ChangeNotifier {
  bool isLoading = false;
  final url = Uri.parse(ApiConst.login);

  Future login({
    required BuildContext context,
    required String phone,
    required String password,
  }) async {
    isLoading = true;
    notifyListeners();
    try {
      final response = await http.post(
        url,
        body: jsonEncode({
          "phone": phone,
          "password": password,
        }),
      );
      final data = jsonDecode(response.body);
      print(data);
      if (response.statusCode == 200) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("success")));
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => MyHomePage()),
        );
      } else if (response.statusCode == 401) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("phone or password incorrect")));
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
