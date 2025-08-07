import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:notesapp/core/constants.dart';

class NoteToolBar extends StatelessWidget {
  const NoteToolBar({
    super.key,
    required this.quillConrtroller,
  });

  final QuillController quillConrtroller;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
          color: white,
          border: Border.all(
              color: primary, strokeAlign: BorderSide.strokeAlignOutside),
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            const BoxShadow(
              color: primary,
              offset: Offset(4, 4),
              blurRadius: 4,
            )
          ]),
      child: QuillSimpleToolbar(
        controller: quillConrtroller,
        config: QuillSimpleToolbarConfig(
          multiRowsDisplay: false,
          showFontFamily: false,
          showSubscript: false,
          showSuperscript: false,
          showSmallButton: false,
          showInlineCode: false,
          showAlignmentButtons: false,
          showHeaderStyle: false,
          showIndent: false,
          showDirection: false,
          showListCheck: false,
          showCodeBlock: false,
          showQuote: false,
          showLink: false,
          showDividers: false,
          buttonOptions: QuillSimpleToolbarButtonOptions(
              undoHistory: QuillToolbarHistoryButtonOptions(
                  iconData: FontAwesomeIcons.arrowRotateLeft, iconSize: 18),
              redoHistory: QuillToolbarHistoryButtonOptions(
                  iconData: FontAwesomeIcons.arrowRotateRight, iconSize: 18),
              bold: QuillToolbarToggleStyleButtonOptions(
                iconData: FontAwesomeIcons.bold,
                iconSize: 18,
              ),
              italic: QuillToolbarToggleStyleButtonOptions(
                  iconData: FontAwesomeIcons.italic, iconSize: 18),
              underLine: QuillToolbarToggleStyleButtonOptions(
                  iconData: FontAwesomeIcons.underline, iconSize: 18),
              strikeThrough: QuillToolbarToggleStyleButtonOptions(
                  iconData: FontAwesomeIcons.strikethrough, iconSize: 18),
              // codeBlock: QuillToolbarToggleStyleButtonOptions(
              //     iconData: FontAwesomeIcons.code, iconSize: 22),
              // inlineCode: QuillToolbarToggleStyleButtonOptions(
              //     iconData: FontAwesomeIcons.code, iconSize: 22),
              color: QuillToolbarColorButtonOptions(
                  iconData: FontAwesomeIcons.palette, iconSize: 18),
              backgroundColor: QuillToolbarColorButtonOptions(
                  iconData: FontAwesomeIcons.fillDrip, iconSize: 18),
              clearFormat: QuillToolbarClearFormatButtonOptions(
                  iconData: FontAwesomeIcons.textSlash, iconSize: 18),
              listNumbers: QuillToolbarToggleStyleButtonOptions(
                  iconData: FontAwesomeIcons.listOl),
              listBullets: QuillToolbarToggleStyleButtonOptions(
                  iconData: FontAwesomeIcons.listUl, iconSize: 18),
              search: QuillToolbarSearchButtonOptions(
                  iconData: FontAwesomeIcons.magnifyingGlass, iconSize: 18)),
        ),
      ),
    );
  }
}
