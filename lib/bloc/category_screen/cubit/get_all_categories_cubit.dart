import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fundev_x/core/utils/shared_preferences_helper.dart';
import 'package:http/http.dart' as http;

import '../model/get_categories_response_model.dart';
import '../state/get_categories_state.dart';

class GetAllCategoriesCubit extends Cubit<GetCategoriesState> {
  GetAllCategoriesCubit() : super(GetCategoriesInitialState());

  Future<void> getAllCategories() async {
    final Uri url = Uri.parse(
      'https://5c1d-176-29-209-123.ngrok-free.app/ECOMMERCE/categories/getAllCategories.php',
    );

    emit(GetCategoriesLoadingState());

    try {
      final accessToken = SharedPreferencesHelper.getString('access_token');

      final response = await http.get(
        url,
        headers: {'Authorization': 'Bearer $accessToken'},

      );

      print('Get All Categories Status Code: ${response.statusCode}');
      print('Get All Categories Response Body: ${response.body}');

      final decodedJson = jsonDecode(response.body);

      final getAllCategoriesResponse = GetCategoriesResponseModel.fromJson(
        decodedJson,
      );

      if (response.statusCode == 200 &&
          getAllCategoriesResponse.result == true) {
        emit(GetCategoriesLoadedState(getAllCategoriesResponse));
      } else {
        emit(
          GetCategoriesErrorState(
            decodedJson['message']?.toString() ?? 'Failed to load categories',
          ),
        );
      }
    } catch (e) {
      emit(GetCategoriesErrorState('Error: $e'));
    }
  }
}
