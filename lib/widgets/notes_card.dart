import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:notesapp/change_notifiers/new_note_controller.dart';
import 'package:notesapp/change_notifiers/notes_providers.dart';
import 'package:notesapp/core/constants.dart';
import 'package:notesapp/core/dialogs.dart';
import 'package:notesapp/core/utils.dart';
import 'package:notesapp/models/note.dart';
import 'package:provider/provider.dart';

import '../pages/new_or_edit_note_page.dart';
import 'note_tag.dart';

class NotesCard extends StatelessWidget {
  const NotesCard({
    required this.note,
    required this.isInGrid,
    super.key,
  });

  final Note note;
  final bool isInGrid;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Handle card tap
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChangeNotifierProvider(
              create: (_) => NewNoteController()..note = note,
              child: NewOrEditNotePage(
                isNewNote: false,
              ),
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
            color: white,
            border: Border.all(color: primary, width: 2),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: primary.withOpacity(0.5),
                offset: Offset(4, 4),
              )
            ]),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (note.title != null) ...[
              Text(
                note.title!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16, color: gray900),
              ),
              const SizedBox(height: 4)
            ],
            if (note.tags != null) ...[
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(
                    note.tags!.length,
                    (index) => NoteTag(label: note.tags![index]),
                  ),
                ),
              ),
              SizedBox(height: 4)
            ],
            if (note.content != null)
              isInGrid
                  ? Expanded(
                      child: Text(
                        note.content!,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: gray700),
                      ),
                    )
                  : Text(
                      note.content!,
                      style: TextStyle(color: gray700),
                    ),
            if (isInGrid) Spacer(),
            Row(
              children: [
                Text(
                  toShortDate(note.dateModified),
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: gray500),
                ),
                Spacer(),
                GestureDetector(
                  onTap: () async {
                    final shouldDelete = await showConformationDialog(
                            context: context,
                            title: 'Do you want to delete this note !') ??
                        false;
                    if (shouldDelete && context.mounted) {
                      context.read<NotesProviders>().deleteNote(note);
                    }
                  },
                  child: FaIcon(
                    FontAwesomeIcons.trash,
                    color: gray500,
                    size: 16,
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
