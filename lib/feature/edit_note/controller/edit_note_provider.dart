import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../model/edit_note_response_model.dart';

class EditNoteProvider extends ChangeNotifier {
  bool isLoading = false;
  EditNoteResponseModel? editNoteResponse;

  Future<bool> editNote({
    required BuildContext context,
    required int id,
    required String title,
    required String content,
  }) async {
    if (title.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Title is required'),
        ),
      );
      return false;
    }

    if (content.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Content is required'),
        ),
      );
      return false;
    }

    final Uri url = Uri.parse(
      'https://f792-176-29-209-123.ngrok-free.app/NOTES/notes/edit_notes.php',
    );

    try {
      isLoading = true;
      notifyListeners();

      final Map<String, dynamic> requestBody = {
        "id": id,
        "title": title.trim(),
        "content": content.trim(),
      };

      print("Edit Request Body: ${jsonEncode(requestBody)}");

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(requestBody),
      );

      print("Edit Status Code: ${response.statusCode}");
      print("Edit Response Body: ${response.body}");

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

      editNoteResponse = EditNoteResponseModel.fromJson(decodedJson);

      if ((response.statusCode == 200 || response.statusCode == 201) &&
          editNoteResponse!.status == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(editNoteResponse!.message),
          ),
        );

        print("Updated Note ID: ${editNoteResponse!.data?.id}");
        print("Updated Note Title: ${editNoteResponse!.data?.title}");
        print("Updated Note Content: ${editNoteResponse!.data?.content}");

        return true;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              editNoteResponse?.message.isNotEmpty == true
                  ? editNoteResponse!.message
                  : 'Failed to update note',
            ),
          ),
        );
        return false;
      }
    } catch (e) {
      print("Edit Catch Error: $e");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Something went wrong: $e'),
        ),
      );
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
      print("Edit Finally block executed");
    }
  }
}