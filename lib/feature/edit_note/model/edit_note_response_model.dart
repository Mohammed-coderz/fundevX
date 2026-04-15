
import '../../shared/models/note_model.dart';

class EditNoteResponseModel {
  final bool status;
  final String message;
  final NoteModel? data;

  EditNoteResponseModel({
    required this.status,
    required this.message,
    this.data,
  });

  factory EditNoteResponseModel.fromJson(Map<String, dynamic> json) {
    return EditNoteResponseModel(
      status: json['status'] == true,
      message: json['message']?.toString() ?? '',
      data: json['data'] != null ? NoteModel.fromJson(json['data']) : null,
    );
  }
}