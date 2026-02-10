import 'package:flutter/material.dart';

/// A dialog for adding a new note to Divine's focus board.
///
/// This widget demonstrates three [AlertDialog] constructor properties:
/// - [AlertDialog.contentPadding]
/// - [AlertDialog.scrollable]
/// - [AlertDialog.elevation]
///
/// These properties are distinct from the ones shown in
/// [DeleteConfirmationDialog], [EditNoteDialog], and [NoteDetailDialog].
class AddNoteDialog extends StatefulWidget {
  const AddNoteDialog({super.key});

  @override
  State<AddNoteDialog> createState() => _AddNoteDialogState();
}

class _AddNoteDialogState extends State<AddNoteDialog> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return AlertDialog(
      // ┌──────────────────────────────────────────────────────────────────┐
      // │  DEMONSTRATED PROPERTY: contentPadding                          │
      // │                                                                  │
      // │  • Default value:  EdgeInsets.fromLTRB(24.0, 20.0, 24.0, 24.0)  │
      // │  • Our value:      EdgeInsets.fromLTRB(24, 8, 24, 0)            │
      // │  • Effect:         Reduces padding around the content area,     │
      // │                    allowing the text field to sit snugly under  │
      // │                    the title without excessive whitespace.       │
      // │  • Real-world reason: When dialogs contain interactive inputs   │
      // │    like text fields, tighter padding keeps the UI compact and   │
      // │    avoids the "floating in space" look. Apps like Notion and    │
      // │    Todoist use compact dialog layouts for quick-entry flows.    │
      // └──────────────────────────────────────────────────────────────────┘
      contentPadding: const EdgeInsets.fromLTRB(24, 8, 24, 0),

      // ┌──────────────────────────────────────────────────────────────────┐
      // │  DEMONSTRATED PROPERTY: scrollable                              │
      // │                                                                  │
      // │  • Default value:  false                                         │
      // │  • Our value:      true                                          │
      // │  • Effect:         Wraps the content in a SingleChildScrollView │
      // │                    so the dialog can scroll if the keyboard      │
      // │                    pushes content upward or content overflows.   │
      // │  • Real-world reason: On smaller devices, the soft keyboard     │
      // │    can obscure dialog content. Setting scrollable to true       │
      // │    ensures the user can always scroll to see the full content   │
      // │    and comfortably interact with input fields.                   │
      // └──────────────────────────────────────────────────────────────────┘
      scrollable: true,

      // ┌──────────────────────────────────────────────────────────────────┐
      // │  DEMONSTRATED PROPERTY: elevation                               │
      // │                                                                  │
      // │  • Default value:  6.0 (Material 3 default for dialogs)         │
      // │  • Our value:      12.0                                          │
      // │  • Effect:         The dialog casts a deeper, more prominent    │
      // │                    shadow, giving it a stronger sense of depth  │
      // │                    and visual separation from the background.    │
      // │  • Real-world reason: Higher elevation draws more attention to  │
      // │    the dialog, which is appropriate for creation workflows      │
      // │    where you want the user to focus entirely on the input.      │
      // │    It also establishes a clear visual hierarchy between the     │
      // │    dialog and the dimmed content behind it.                      │
      // └──────────────────────────────────────────────────────────────────┘
      elevation: 12,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),

      icon: Icon(
        Icons.note_add_rounded,
        color: colorScheme.primary,
        size: 32,
      ),

      title: const Text('New Note'),

      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Samiratu requires all notes to be study-related. '
            'Divine, make it count.',
            style: TextStyle(
              fontSize: 13,
              color: colorScheme.outline,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            autofocus: true,
            maxLines: 3,
            minLines: 1,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              hintText: 'Type your note here...',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: colorScheme.surfaceContainerHighest.withValues(
                alpha: 0.3,
              ),
            ),
          ),
        ],
      ),

      actionsPadding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
      actionsAlignment: MainAxisAlignment.end,

      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(null),
          child: const Text('Cancel'),
        ),
        FilledButton.icon(
          onPressed: () {
            final text = _controller.text.trim();
            if (text.isNotEmpty) {
              Navigator.of(context).pop(text);
            }
          },
          icon: const Icon(Icons.add, size: 18),
          label: const Text('Add Note'),
        ),
      ],
    );
  }
}
