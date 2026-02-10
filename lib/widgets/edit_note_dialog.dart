import 'package:flutter/material.dart';

/// A dialog for editing an existing note.
///
/// This widget demonstrates three [AlertDialog] constructor properties:
/// - [AlertDialog.actionsPadding]
/// - [AlertDialog.insetPadding]
/// - [AlertDialog.clipBehavior]
///
/// These properties are distinct from the ones shown in
/// [DeleteConfirmationDialog], [AddNoteDialog], and [NoteDetailDialog].
class EditNoteDialog extends StatefulWidget {
  /// The current text of the note being edited.
  final String currentText;

  const EditNoteDialog({
    super.key,
    required this.currentText,
  });

  @override
  State<EditNoteDialog> createState() => _EditNoteDialogState();
}

class _EditNoteDialogState extends State<EditNoteDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.currentText);
  }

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
      // │  DEMONSTRATED PROPERTY: insetPadding                            │
      // │                                                                  │
      // │  • Default value:  EdgeInsets.symmetric(                         │
      // │                      horizontal: 40.0, vertical: 24.0)          │
      // │  • Our value:      EdgeInsets.symmetric(                         │
      // │                      horizontal: 20.0, vertical: 24.0)          │
      // │  • Effect:         The dialog stretches wider, using more of    │
      // │                    the screen's horizontal space. The default   │
      // │                    40px margin on each side is halved to 20px.  │
      // │  • Real-world reason: For edit forms that contain text fields,  │
      // │    giving users more horizontal room reduces line wrapping and  │
      // │    makes multiline editing more comfortable. Messaging apps     │
      // │    and note-taking apps often use wider dialogs for text input. │
      // └──────────────────────────────────────────────────────────────────┘
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),

      // ┌──────────────────────────────────────────────────────────────────┐
      // │  DEMONSTRATED PROPERTY: clipBehavior                            │
      // │                                                                  │
      // │  • Default value:  Clip.none                                     │
      // │  • Our value:      Clip.antiAliasWithSaveLayer                   │
      // │  • Effect:         Content that overflows the dialog's rounded  │
      // │                    corners is clipped with anti-aliasing, so    │
      // │                    background elements or large text fields     │
      // │                    don't bleed past the border radius.           │
      // │  • Real-world reason: When a dialog has a custom shape (like   │
      // │    rounded corners) and contains elements that might touch the  │
      // │    edges — such as a colored header bar, image, or filled       │
      // │    text field — Clip.none lets content overflow the corners.    │
      // │    Using antiAliasWithSaveLayer ensures a polished, artifact-  │
      // │    free clipping at the cost of a small performance overhead.   │
      // └──────────────────────────────────────────────────────────────────┘
      clipBehavior: Clip.antiAliasWithSaveLayer,

      // ┌──────────────────────────────────────────────────────────────────┐
      // │  DEMONSTRATED PROPERTY: actionsPadding                          │
      // │                                                                  │
      // │  • Default value:  EdgeInsets.zero (Material 3) — actions rely  │
      // │                    on their own internal padding only.           │
      // │  • Our value:      EdgeInsets.fromLTRB(16, 8, 16, 16)           │
      // │  • Effect:         Adds consistent spacing around the action    │
      // │                    buttons, pushing them inward from the dialog │
      // │                    edges and adding breathing room above.        │
      // │  • Real-world reason: Custom actionsPadding gives designers     │
      // │    fine-grained control over button placement. It's especially  │
      // │    useful when buttons have different sizes or when you want    │
      // │    tighter/looser spacing than the default provides.            │
      // └──────────────────────────────────────────────────────────────────┘
      actionsPadding: const EdgeInsets.fromLTRB(16, 8, 16, 16),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),

      icon: Icon(
        Icons.edit_rounded,
        color: colorScheme.primary,
        size: 28,
      ),

      title: const Text('Edit Note'),

      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Update the note below. Samiratu appreciates clear, '
              'concise study notes.',
              style: TextStyle(
                fontSize: 13,
                color: colorScheme.outline,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              autofocus: true,
              maxLines: 4,
              minLines: 2,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: 'Edit your note...',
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
      ),

      actionsAlignment: MainAxisAlignment.end,

      actions: [
        OutlinedButton(
          onPressed: () => Navigator.of(context).pop(null),
          child: const Text('Discard'),
        ),
        const SizedBox(width: 8),
        FilledButton.icon(
          onPressed: () {
            final text = _controller.text.trim();
            if (text.isNotEmpty) {
              Navigator.of(context).pop(text);
            }
          },
          icon: const Icon(Icons.check, size: 18),
          label: const Text('Save'),
        ),
      ],
    );
  }
}
