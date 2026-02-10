import 'package:flutter/material.dart';

/// A reusable delete confirmation dialog.
///
/// This widget demonstrates two properties of [AlertDialog] constructor properties:
/// - [AlertDialog.shape]
/// - [AlertDialog.actionsAlignment]
///
/// The third demonstrated property ([barrierDismissible]) is set on
/// [showDialog] in [HomeScreen] since it belongs to the dialog launcher,
/// not the dialog widget itself.
class DeleteConfirmationDialog extends StatelessWidget {
  /// The title of the note being deleted, shown in the dialog body.
  final String noteTitle;

  const DeleteConfirmationDialog({
    super.key,
    required this.noteTitle,
  });

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return AlertDialog(
      // ┌──────────────────────────────────────────────────────────────────┐
      // │  DEMONSTRATED PROPERTY #2: shape                                │
      // │                                                                  │
      // │  • Default value:  RoundedRectangleBorder with 28.0 radius      │
      // │                    (Material 3 default)                          │
      // │  • Our value:      RoundedRectangleBorder with 16.0 radius      │
      // │  • Effect:         The dialog corners are noticeably tighter     │
      // │                    and sharper compared to the soft M3 default.  │
      // │                    This creates a more compact, card-like feel.  │
      // │  • Real-world reason: Many design systems (e.g., a fintech or   │
      // │    enterprise brand) use smaller radii to convey precision and   │
      // │    professionalism. Adjusting shape ensures the dialog matches   │
      // │    the product's visual language rather than generic defaults.   │
      // │    It's also useful for maintaining consistency across custom    │
      // │    cards, sheets, and dialogs within the same app.              │
      // └──────────────────────────────────────────────────────────────────┘
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),

      // ┌──────────────────────────────────────────────────────────────────┐
      // │  DEMONSTRATED PROPERTY #3: actionsAlignment                     │
      // │                                                                  │
      // │  • Default value:  null (which results in end-alignment, i.e.,  │
      // │                    buttons pushed to the right side)             │
      // │  • Our value:      MainAxisAlignment.spaceBetween               │
      // │  • Effect:         "Cancel" is pushed to the far left and       │
      // │                    "Delete" to the far right, with maximum      │
      // │                    space between them.                           │
      // │  • Real-world reason: Placing the safe action ("Cancel") far    │
      // │    from the destructive action ("Delete") reduces the chance    │
      // │    of a mis-tap — especially critical on mobile where touch     │
      // │    targets are close together. This pattern follows Fitts's Law │
      // │    principles and is recommended by Material Design guidelines  │
      // │    for high-consequence confirmations.                          │
      // └──────────────────────────────────────────────────────────────────┘
      actionsAlignment: MainAxisAlignment.spaceBetween,

      icon: Icon(
        Icons.warning_amber_rounded,
        color: colorScheme.error,
        size: 32,
      ),

      title: const Text('Hold On!'),

      content: Text(
        'Are you sure Divine is concentrating right now?\n\n'
        'Because deleting "$noteTitle" is serious business!\n\n'
        'Samiratu (our facilitator) will not be happy if '
        'you delete this without permission. Proceed at your own risk.',
        style: const TextStyle(fontSize: 15),
      ),

      actionsPadding: const EdgeInsets.fromLTRB(24, 0, 24, 20),

      actions: [
        // Safe action — outlined to de-emphasize.
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),

        // Destructive action — filled + error color to signal danger.
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          style: FilledButton.styleFrom(
            backgroundColor: colorScheme.error,
            foregroundColor: colorScheme.onError,
          ),
          child: const Text('Delete'),
        ),
      ],
    );
  }
}
