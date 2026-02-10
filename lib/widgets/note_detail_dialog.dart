import 'package:flutter/material.dart';

/// A read-only dialog that displays note details.
///
/// This widget demonstrates three [AlertDialog] constructor properties:
/// - [AlertDialog.backgroundColor]
/// - [AlertDialog.titleTextStyle]
/// - [AlertDialog.contentTextStyle]
///
/// These properties are distinct from the ones shown in
/// [DeleteConfirmationDialog], [AddNoteDialog], and [EditNoteDialog].
class NoteDetailDialog extends StatelessWidget {
  /// The note text to display.
  final String noteTitle;

  /// The icon associated with this note.
  final IconData noteIcon;

  const NoteDetailDialog({
    super.key,
    required this.noteTitle,
    required this.noteIcon,
  });

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return AlertDialog(
      // ┌──────────────────────────────────────────────────────────────────┐
      // │  DEMONSTRATED PROPERTY: backgroundColor                        │
      // │                                                                  │
      // │  • Default value:  colorScheme.surfaceContainerHigh             │
      // │                    (Material 3 default)                          │
      // │  • Our value:      colorScheme.primaryContainer                 │
      // │  • Effect:         The entire dialog surface takes on the       │
      // │                    primary container color instead of the       │
      // │                    neutral surface color, giving it a branded,  │
      // │                    themed appearance.                            │
      // │  • Real-world reason: Colored dialogs are used to signal       │
      // │                    different dialog types visually. An info     │
      // │                    dialog with a brand color feels different    │
      // │                    from a warning dialog with error tones.      │
      // │                    Apps like Duolingo and Headspace use colored │
      // │                    dialogs to reinforce context and mood.       │
      // └──────────────────────────────────────────────────────────────────┘
      backgroundColor: colorScheme.primaryContainer,

      // ┌──────────────────────────────────────────────────────────────────┐
      // │  DEMONSTRATED PROPERTY: titleTextStyle                          │
      // │                                                                  │
      // │  • Default value:  textTheme.headlineSmall (Material 3)         │
      // │  • Our value:      Custom bold style with onPrimaryContainer    │
      // │                    color and 20px size.                          │
      // │  • Effect:         The title uses a custom font weight, size,   │
      // │                    and color instead of the theme's default     │
      // │                    headline style.                               │
      // │  • Real-world reason: When a dialog has a custom background     │
      // │                    color, the default title style may not have  │
      // │                    sufficient contrast. Overriding titleText-   │
      // │                    Style ensures readability and lets you match │
      // │                    the typography to the dialog's visual tone.  │
      // └──────────────────────────────────────────────────────────────────┘
      titleTextStyle: textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.bold,
        color: colorScheme.onPrimaryContainer,
        fontSize: 20,
      ),

      // ┌──────────────────────────────────────────────────────────────────┐
      // │  DEMONSTRATED PROPERTY: contentTextStyle                        │
      // │                                                                  │
      // │  • Default value:  textTheme.bodyMedium (Material 3)            │
      // │  • Our value:      Custom style with 15px size and              │
      // │                    onPrimaryContainer color at 85% opacity.     │
      // │  • Effect:         The body text appears slightly muted         │
      // │                    compared to the title while still being      │
      // │                    clearly legible against the colored bg.      │
      // │  • Real-world reason: Differentiating title and content text    │
      // │                    styles creates visual hierarchy inside the   │
      // │                    dialog. The content should support the title │
      // │                    without competing for attention. This is a   │
      // │                    core typography principle in Material Design. │
      // └──────────────────────────────────────────────────────────────────┘
      contentTextStyle: textTheme.bodyMedium?.copyWith(
        fontSize: 15,
        color: colorScheme.onPrimaryContainer.withValues(alpha: 0.85),
        height: 1.5,
      ),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),

      icon: Icon(
        noteIcon,
        color: colorScheme.onPrimaryContainer,
        size: 36,
      ),

      title: const Text('Note Details'),

      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colorScheme.surface.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(noteTitle),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(
                Icons.info_outline,
                size: 16,
                color: colorScheme.onPrimaryContainer.withValues(alpha: 0.6),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Supervised by Samiratu. Stay on track, Divine.',
                  style: TextStyle(
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    color: colorScheme.onPrimaryContainer.withValues(
                      alpha: 0.6,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),

      actionsPadding: const EdgeInsets.fromLTRB(24, 8, 24, 20),

      actions: [
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          style: FilledButton.styleFrom(
            backgroundColor: colorScheme.onPrimaryContainer,
            foregroundColor: colorScheme.primaryContainer,
          ),
          child: const Text('Got it'),
        ),
      ],
    );
  }
}
