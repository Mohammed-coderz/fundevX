import 'category_model.dart';

class GetCategoriesResponseModel {
  final bool result;
  final List<CategoryModel> data;

  GetCategoriesResponseModel({
    required this.result,
    required this.data,
  });

  factory GetCategoriesResponseModel.fromJson(Map<String, dynamic> json) {
    return GetCategoriesResponseModel(
      result: json['result'] ?? false,
      data: json['data'] != null
          ? List<CategoryModel>.from(
        (json['data'] as List).map((e) => CategoryModel.fromJson(e)),
      )
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'result': result,
      'data': data.map((e) => e.toJson()).toList(),
    };
  }
}