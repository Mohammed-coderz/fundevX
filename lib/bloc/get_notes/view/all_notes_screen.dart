import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/get_notes_cubit.dart';
import '../model/note_model.dart';
import '../state/get_notes_state.dart';
import 'widgets/note_card.dart';

class AllNotesScreen extends StatefulWidget {
  const AllNotesScreen({super.key});

  @override
  State<AllNotesScreen> createState() => _AllNotesScreenState();
}

class _AllNotesScreenState extends State<AllNotesScreen> {
  @override
  void initState() {
    super.initState();
    context.read<GetNotesCubit>().getNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Notes'),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () async {}, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: BlocConsumer<GetNotesCubit, GetNotesState>(
        listener: (context, state) {},
        builder: (context, state) {
          if (state is GetNotesLoadingState) {
            return Center(child: CircularProgressIndicator());
          }
          else if (state is GetNotesErrorState) {
            return Center(
              child: Column(
                children: [
                  Text(
                    state.message,
                    style: TextStyle(
                    color: Colors.red,
                    fontSize: 30,
                    fontWeight: FontWeight.bold
                  ),
                  ),
                  ElevatedButton(onPressed: () {
                    context.read<GetNotesCubit>().getNotes();

                  }, child: Text("try again")),
                ],
              ),
            );
          }
          else if (state is GetNotesLoadedState) {
            return ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: state.notes.length,
              itemBuilder: (context, index) {
                return NoteCard(
                  note: NoteModel(
                    id: state.notes[index].id,
                    title: state.notes[index].title,
                    content: state.notes[index].content,
                  ),
                );
              },
            );
          }
          else{
            return SizedBox();
          }
        },
      ),
    );
  }
}

