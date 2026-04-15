import 'package:fundev_x/bloc/get_notes/model/note_model.dart';

abstract class GetNotesState {}

class GetNotesInitialState extends GetNotesState {}

class GetNotesLoadingState extends GetNotesState {}

class GetNotesLoadedState extends GetNotesState {
  final List<NoteModel> notes;
  GetNotesLoadedState(this.notes);
}

class GetNotesErrorState extends GetNotesState {
  final String message;
  GetNotesErrorState(this.message);
}
