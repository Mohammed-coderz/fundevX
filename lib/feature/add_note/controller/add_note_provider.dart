import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../model/add_note_response_model.dart';

class AddNoteProvider extends ChangeNotifier {
  bool isLoading = false;
  AddNoteResponseModel? addNoteResponse;

  Future<bool> addNote({
    required BuildContext context,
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
      'https://f792-176-29-209-123.ngrok-free.app/NOTES/notes/create_note.php',
    );

    try {
      isLoading = true;
      notifyListeners();

      final Map<String, dynamic> requestBody = {
        "title": title.trim(),
        "content": content.trim(),
      };

      print("Request Body: ${jsonEncode(requestBody)}");

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(requestBody),
      );

      print("Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");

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

      addNoteResponse = AddNoteResponseModel.fromJson(decodedJson);

      if ((response.statusCode == 200 || response.statusCode == 201) &&
          addNoteResponse!.status == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(addNoteResponse!.message),
          ),
        );

        print("Added Note ID: ${addNoteResponse!.data?.id}");
        print("Added Note Title: ${addNoteResponse!.data?.title}");
        print("Added Note Content: ${addNoteResponse!.data?.content}");

        return true;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              addNoteResponse?.message.isNotEmpty == true
                  ? addNoteResponse!.message
                  : 'Failed to add note',
            ),
          ),
        );
        return false;
      }
    } catch (e) {
      print("Catch Error: $e");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Something went wrong: $e'),
        ),
      );
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
      print("Finally block executed");
    }
  }
}