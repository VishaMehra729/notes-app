// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:notesapp/change_notifiers/notes_providers.dart';
// import 'package:notesapp/widgets/note_fab.dart';
// import 'package:notesapp/widgets/notes_grid.dart';
// import 'package:notesapp/widgets/notes_list.dart';
// import 'package:notesapp/widgets/search_field.dart';
// import 'package:notesapp/widgets/view_options.dart';
// import 'package:provider/provider.dart';
// import '../models/note.dart';
// import '../widgets/no_notes.dart';
// import '../widgets/note_icon_button_outlined.dart';
// import 'new_or_edit_note_page.dart';

// class MainPage extends StatefulWidget {
//   const MainPage({super.key});

//   @override
//   State<MainPage> createState() => _MainPageState();
// }

// class _MainPageState extends State<MainPage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Notes shaala 📒'),
//         actions: [
//           NoteIconButtonOutlined(
//             icon: FontAwesomeIcons.rightFromBracket,
//             onPressed: () {},
//           ),
//         ],
//       ), //create a new page
//       floatingActionButton: NoteFab(
//         onPressed: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => ChangeNotifierProvider(
//                 create: (context) => NotesProviders(),
//                 child: const NewOrEditNotePage(
//                   isNewNote: true,
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//       body: Consumer<NotesProviders>(builder: (context, notesProvider, child) {
//         final List<Note> notes = notesProvider.notes;
//         return notes.isEmpty && notesProvider.searchTerm.isEmpty
//             ? const NoNotes()
//             : Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   children: [
//                     SearchField(),
//                     if (notes.isNotEmpty) ...[
//                       ViewOptions(),
//                       // notes container
//                       Expanded(
//                         child: notesProvider.isGrid
//                             ? NotesGrid(
//                                 notes: notes,
//                               )
//                             : NotesList(notes: notes),
//                       )
//                     ] else
//                       Expanded(
//                           child: Center(
//                               child: Text(
//                         'No notes found for your search query! ',
//                         textAlign: TextAlign.center,
//                       )))
//                   ],
//                 ),
//               );
//       }),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:notesapp/change_notifiers/notes_providers.dart';
import 'package:notesapp/widgets/note_fab.dart';
import 'package:notesapp/widgets/notes_grid.dart';
import 'package:notesapp/widgets/notes_list.dart';
import 'package:notesapp/widgets/search_field.dart';
import 'package:notesapp/widgets/view_options.dart';
import 'package:provider/provider.dart';
import '../models/note.dart';
import '../widgets/no_notes.dart';
import '../widgets/note_icon_button_outlined.dart';
import 'new_or_edit_note_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notes shaala 📒'),
        actions: [
          NoteIconButtonOutlined(
            icon: FontAwesomeIcons.rightFromBracket,
            onPressed: () {},
          ),
        ],
      ),
      floatingActionButton: NoteFab(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const NewOrEditNotePage(
                isNewNote: true,
              ),
            ),
          );
        },
      ),
      body: Consumer<NotesProviders>(builder: (context, notesProvider, child) {
        final List<Note> notes = notesProvider.notes;
        return notes.isEmpty && notesProvider.searchTerm.isEmpty
            ? const NoNotes()
            : Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    SearchField(),
                    if (notes.isNotEmpty) ...[
                      ViewOptions(),
                      Expanded(
                        child: notesProvider.isGrid
                            ? NotesGrid(notes: notes)
                            : NotesList(notes: notes),
                      ),
                    ] else
                      const Expanded(
                        child: Center(
                          child: Text(
                            'No notes found for your search query!',
                            textAlign: TextAlign.center,
                          ),
                        ),
                      )
                  ],
                ),
              );
      }),
    );
  }
}
