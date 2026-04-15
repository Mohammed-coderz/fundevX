import '../../shared/models/note_model.dart';

class GetNotesResponseModel {
  final bool status;
  final String message;
  final List<NoteModel> data;

  GetNotesResponseModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory GetNotesResponseModel.fromJson(Map<String, dynamic> json) {
    return GetNotesResponseModel(
      status: json['status'] == true,
      message: json['message']?.toString() ?? '',
      data: json['data'] != null
          ? List<NoteModel>.from(
        (json['data'] as List).map((e) => NoteModel.fromJson(e)),
      )
          : [],
    );
  }
}