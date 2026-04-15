import '../model/get_categories_response_model.dart';

abstract class GetCategoriesState {}

class GetCategoriesInitialState extends GetCategoriesState {}

class GetCategoriesLoadingState extends GetCategoriesState {}

class GetCategoriesLoadedState extends GetCategoriesState {
  final GetCategoriesResponseModel response;

  GetCategoriesLoadedState(this.response);
}

class GetCategoriesErrorState extends GetCategoriesState {
  final String message;

  GetCategoriesErrorState(this.message);
}
