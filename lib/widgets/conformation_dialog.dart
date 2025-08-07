import 'package:flutter/material.dart';
import 'package:notesapp/widgets/dialog_card.dart';

import 'note_button.dart';

class ConformationDialog extends StatelessWidget {
  const ConformationDialog({
    super.key,
    required this.title,
  });
  final String title;
  @override
  Widget build(BuildContext context) {
    return DialogCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Do you want to save the note ?',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.start,
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              NoteButton(
                onPressed: () => Navigator.pop(context, false),
                isOutlined: true,
                child: Text('No'),
              ),
              SizedBox(width: 8),
              NoteButton(
                child: Text('Yes'),
                onPressed: () => Navigator.pop(context, true),
              ),
            ],
          )
        ],
      ),
    );
  }
}
