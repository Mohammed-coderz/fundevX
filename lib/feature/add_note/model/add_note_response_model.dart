
import '../../shared/models/note_model.dart';

class AddNoteResponseModel {
  final bool status;
  final String message;
  final NoteModel? data;

  AddNoteResponseModel({
    required this.status,
    required this.message,
    this.data,
  });

  factory AddNoteResponseModel.fromJson(Map<String, dynamic> json) {
    return AddNoteResponseModel(
      status: json['status'] == true,
      message: json['message']?.toString() ?? '',
      data: json['data'] != null
          ? NoteModel.fromJson(json['data'])
          : null,
    );
  }
}