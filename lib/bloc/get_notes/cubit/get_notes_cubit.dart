import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import '../model/get_notes_response_model.dart';
import '../state/get_notes_state.dart';

class GetNotesCubit extends Cubit<GetNotesState> {
  GetNotesCubit() : super(GetNotesInitialState());

  Future<void> getNotes() async {
    final Uri url = Uri.parse(
      'https://f792-176-29-209-123.ngrok-free.app/NOTES/notes/get_notes.php',
    );
    GetNotesResponseModel? getNotesResponse;

    emit(GetNotesLoadingState());
    try {
      final response = await http.get(url);

      final decodedJson = jsonDecode(response.body);
      getNotesResponse = GetNotesResponseModel.fromJson(decodedJson);
      if (response.statusCode == 200 && getNotesResponse.status == true) {
        emit(GetNotesLoadedState(getNotesResponse.data));
      } else{
        emit(GetNotesErrorState(getNotesResponse.message ?? "something went wrong"));
      }
    } catch (e) {
      emit(GetNotesErrorState("something went wrong : $e "));
    }
  }
}
