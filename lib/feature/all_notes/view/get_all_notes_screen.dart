import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../edit_note/view/edit_note_screen.dart';
import '../provider/get_notes_provider.dart';

class GetAllNotesScreen extends StatefulWidget {
  const GetAllNotesScreen({super.key});

  @override
  State<GetAllNotesScreen> createState() => _GetAllNotesScreenState();
}

class _GetAllNotesScreenState extends State<GetAllNotesScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<GetNotesProvider>().getNotes(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<GetNotesProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('All Notes'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () async {
              await provider.getNotes(context);
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: provider.isLoading
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : provider.notesList.isEmpty
          ? const Center(
        child: Text(
          'No notes found',
          style: TextStyle(fontSize: 18),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: provider.notesList.length,
        itemBuilder: (context, index) {
          final note = provider.notesList[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    note.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    note.content,
                    style: const TextStyle(fontSize: 15),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'ID: ${note.id}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => EditNoteScreen(note: note),
                          ),
                        );

                        if (result == true && mounted) {
                          await provider.getNotes(context);
                        }
                      },
                      icon: const Icon(Icons.edit),
                      label: const Text('Edit'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}