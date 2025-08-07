import 'package:flutter/material.dart';
import 'package:notesapp/models/note.dart';
import 'package:notesapp/widgets/notes_card.dart';

class NotesGrid extends StatelessWidget {
  const NotesGrid({
    required this.notes,
    super.key,
  });
  final List<Note> notes;
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
        itemCount: notes.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, crossAxisSpacing: 4, mainAxisSpacing: 4),
        itemBuilder: (context, int index) {
          //note card
          return NotesCard(
            note: notes[index],
            isInGrid: true,
          );
        });
  }
}
