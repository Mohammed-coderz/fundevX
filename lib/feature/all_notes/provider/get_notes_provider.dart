import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../model/get_notes_response_model.dart';
import '../../shared/models/note_model.dart';

class GetNotesProvider extends ChangeNotifier {
  bool isLoading = false;
  List<NoteModel> notesList = [];
  GetNotesResponseModel? getNotesResponse;

  Future<bool> getNotes(BuildContext context) async {
    final Uri url = Uri.parse(
      'https://f792-176-29-209-123.ngrok-free.app/NOTES/notes/get_notes.php',
    );

    try {
      isLoading = true;
      notifyListeners();

      final response = await http.get(url);

      print("Get Notes Status Code: ${response.statusCode}");
      print("Get Notes Response Body: ${response.body}");

      if (response.body.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Empty response from server'),
          ),
        );
        return false;
      }

      final decodedJson = jsonDecode(response.body);

      if (decodedJson is! Map<String, dynamic>) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Invalid response format'),
          ),
        );
        return false;
      }

      getNotesResponse = GetNotesResponseModel.fromJson(decodedJson);

      if ((response.statusCode == 200 || response.statusCode == 201) &&
          getNotesResponse!.status == true) {
        notesList = getNotesResponse!.data;

        print("Notes Count: ${notesList.length}");
        for (var note in notesList) {
          print(
            "ID: ${note.id}, Title: ${note.title}, Content: ${note.content}",
          );
        }

        return true;
      } else {
        notesList = [];
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              getNotesResponse?.message.isNotEmpty == true
                  ? getNotesResponse!.message
                  : 'Failed to fetch notes',
            ),
          ),
        );
        return false;
      }
    } catch (e) {
      print("Get Notes Catch Error: $e");
      notesList = [];

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Something went wrong: $e'),
        ),
      );
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
      print("Get Notes Finally block executed");
    }
  }
}