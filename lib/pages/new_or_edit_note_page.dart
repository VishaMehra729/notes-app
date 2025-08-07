import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:notesapp/change_notifiers/new_note_controller.dart';
import 'package:notesapp/core/constants.dart';
import 'package:notesapp/core/dialogs.dart';
import 'package:notesapp/widgets/note_icon_button_outlined.dart';
import 'package:notesapp/widgets/note_metadata.dart';
import 'package:provider/provider.dart';
import '../widgets/note_toolbar.dart';

class NewOrEditNotePage extends StatefulWidget {
  const NewOrEditNotePage({required this.isNewNote, super.key});
  final bool isNewNote;

  @override
  State<NewOrEditNotePage> createState() => _NewOrEditNotePageState();
}

class _NewOrEditNotePageState extends State<NewOrEditNotePage> {
  late final NewNoteController newNoteController;
  late final TextEditingController titleController;
  late final QuillController quillConrtroller;
  late final FocusNode focusNode;

  @override
  void initState() {
    super.initState();

    newNoteController = context.read<NewNoteController>();
    // Initialize the QuillController
    // If this is a new note, we start with an empty controller
    titleController = TextEditingController(text: newNoteController.title);
    quillConrtroller = QuillController.basic()
      ..addListener(() {
        newNoteController.content = quillConrtroller.document;
      });

    focusNode = FocusNode();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    WidgetsBinding.instance.addPostFrameCallback((timesStamp) {
      // If this is a new note, we want to set the focus on the editor
      if (widget.isNewNote) {
        focusNode.requestFocus();
        // If creating a new note, set readOnly to false
        newNoteController.readOnly = false;
      } else {
        // If editing an existing note, set readOnly to true
        newNoteController.readOnly = true;
        quillConrtroller.document = newNoteController.content;
      }
    });
  }

  @override
  void dispose() {
    titleController.dispose();
    quillConrtroller.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        if (didPop) return;

        if (!newNoteController.canSaveNote) {
          Navigator.pop(context);
          return;
        }

        final bool? shouldSave = await showConformationDialog(
            context: context, title: 'Do you want to save the note!');
        if (shouldSave == null) return;
        if (context.mounted) return;
        if (shouldSave) {
          newNoteController.saveNote(context);
        }
        Navigator.maybePop(context);
      },
      child: Scaffold(
        appBar: AppBar(
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: NoteIconButtonOutlined(
              icon: FontAwesomeIcons.chevronLeft,
              onPressed: () {
                Navigator.maybePop(context);
              },
            ),
          ),
          title: Text(widget.isNewNote ? 'New Note' : 'Edit Note'),
          actions: [
            Selector<NewNoteController, bool>(
              selector: (context, newNoteController) =>
                  newNoteController.readOnly,
              builder: (context, readOnly, child) => NoteIconButtonOutlined(
                icon:
                    readOnly ? FontAwesomeIcons.pen : FontAwesomeIcons.bookOpen,
                onPressed: () {
                  // Toggle readOnly state
                  newNoteController.readOnly = !readOnly;
                  if (newNoteController.readOnly) {
                    FocusScope.of(context).unfocus();
                  } else {
                    focusNode.requestFocus();
                  }
                },
              ),
            ),
            SizedBox(
              width: 12,
            ),
            Selector<NewNoteController, bool>(
              selector: (_, newNoteController) => newNoteController.canSaveNote,
              builder: (_, canSaveNote, __) => NoteIconButtonOutlined(
                icon: FontAwesomeIcons.check,
                onPressed: canSaveNote
                    ? () {
                        newNoteController.saveNote(context);
                        Navigator.pop(context);
                      }
                    : null,
              ),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Selector<NewNoteController, bool>(
                selector: (context, controller) => controller.readOnly,
                builder: (context, readOnly, child) => TextField(
                  controller: titleController,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Title here',
                    hintStyle: TextStyle(color: gray300),
                    border: InputBorder.none,
                  ),
                  canRequestFocus: !readOnly,
                  onChanged: (newValue) {
                    newNoteController.title = newValue;
                  },
                ),
              ),
              NoteMetadata(note: newNoteController.note),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Divider(
                  color: gray500,
                  thickness: 2,
                ),
              ),
              // QuillSimpleToolbar(
              //   controller: quillConrtroller,
              // ),
              Expanded(
                child: Selector<NewNoteController, bool>(
                  selector: (_, controller) => controller.readOnly,
                  builder: (_, readOnly, __) => Column(
                    children: [
                      Expanded(
                        child: QuillEditor.basic(
                          controller: quillConrtroller,
                          config: QuillEditorConfig(
                            placeholder: 'Write your note here...',
                            expands: true,
                          ),
                          focusNode: focusNode,
                          // or true, as needed
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (!newNoteController.readOnly)
                NoteToolBar(quillConrtroller: quillConrtroller),
            ],
          ),
        ),
      ),
    );
  }
}
