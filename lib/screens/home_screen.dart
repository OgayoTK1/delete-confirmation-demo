import 'package:flutter/material.dart';
import 'package:alert_dialog/widgets/add_note_dialog.dart';
import 'package:alert_dialog/widgets/delete_confirmation_dialog.dart';
import 'package:alert_dialog/widgets/edit_note_dialog.dart';
import 'package:alert_dialog/widgets/note_detail_dialog.dart';

/// Divine's personal focus-session note board.
///
/// Each interaction triggers a different [AlertDialog] variant, showcasing
/// a total of **12 distinct AlertDialog properties** across four dialogs:
///
/// | Action       | Dialog                      | Properties                                  |
/// |--------------|-----------------------------|---------------------------------------------|
/// | Long press   | [DeleteConfirmationDialog]   | barrierDismissible, shape, actionsAlignment  |
/// | Tap          | [NoteDetailDialog]           | backgroundColor, titleTextStyle, contentTextStyle |
/// | FAB (+)      | [AddNoteDialog]              | contentPadding, scrollable, elevation        |
/// | Edit icon    | [EditNoteDialog]             | actionsPadding, insetPadding, clipBehavior   |
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  /// Material icons for each note category.
  static const List<IconData> _noteIcons = [
    Icons.phone_android,
    Icons.track_changes,
    Icons.edit_note,
    Icons.psychology,
    Icons.free_breakfast,
    Icons.celebration,
  ];

  /// Divine's class notes — curated under Samiratu's supervision.
  final List<String> _notes = [
    'Flutter AlertDialog deep-dive — stay focused, Divine',
    'Finish the assignment before lunch — Samiratu\'s orders',
    'barrierDismissible = false prevents accidental dismissal',
    'Study shape & actionsAlignment properties thoroughly',
    'Snack break approved by Samiratu (5 mins only)',
    'Celebration plan once Divine aces the Flutter quiz',
  ];

  // ─── Dialog launchers ──────────────────────────────────────────────

  /// Opens [NoteDetailDialog] — tap a note to view its details.
  ///
  /// The dialog demonstrates: backgroundColor, titleTextStyle,
  /// contentTextStyle.
  void _viewDetail(BuildContext context, int index) {
    final icon = _noteIcons[index % _noteIcons.length];
    showDialog<void>(
      context: context,
      builder: (_) => NoteDetailDialog(
        noteTitle: _notes[index],
        noteIcon: icon,
      ),
    );
  }

  /// Opens [EditNoteDialog] — tap the edit icon to modify a note.
  ///
  /// The dialog demonstrates: insetPadding, clipBehavior, actionsPadding.
  Future<void> _editNote(BuildContext context, int index) async {
    final String? updated = await showDialog<String>(
      context: context,
      builder: (_) => EditNoteDialog(currentText: _notes[index]),
    );

    if (updated != null && mounted) {
      setState(() {
        _notes[index] = updated;
      });

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Row(
              children: [
                Icon(Icons.check_circle_outline, color: Colors.white, size: 20),
                SizedBox(width: 10),
                Text('Note updated'),
              ],
            ),
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      }
    }
  }

  /// Opens [AddNoteDialog] via the FAB.
  ///
  /// The dialog demonstrates: contentPadding, scrollable, elevation.
  Future<void> _addNote(BuildContext context) async {
    final String? newNote = await showDialog<String>(
      context: context,
      builder: (_) => const AddNoteDialog(),
    );

    if (newNote != null && mounted) {
      setState(() {
        _notes.add(newNote);
      });

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Row(
              children: [
                Icon(Icons.note_add, color: Colors.white, size: 20),
                SizedBox(width: 10),
                Text('Note added'),
              ],
            ),
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      }
    }
  }

  /// Opens [DeleteConfirmationDialog] — long-press a note to delete it.
  ///
  /// This method uses [showDialog] with [barrierDismissible] set to false.
  /// The dialog itself demonstrates: shape, actionsAlignment.
  Future<void> _confirmDelete(BuildContext context, int index) async {
    final String noteTitle = _notes[index];

    // ┌──────────────────────────────────────────────────────────────────┐
    // │  DEMONSTRATED PROPERTY: barrierDismissible                      │
    // │                                                                  │
    // │  • Default value:  true                                          │
    // │  • Our value:      false                                         │
    // │  • Effect:         Tapping the dark scrim outside the dialog     │
    // │                    does NOT close it. The user MUST press one    │
    // │                    of the action buttons ("Cancel" or "Delete"). │
    // │  • Real-world reason: For destructive/irreversible actions like  │
    // │    deleting data, accidental dismissal could leave the user      │
    // │    unsure whether the action happened. Setting this to false     │
    // │    forces an explicit decision — a standard UX safety pattern    │
    // │    used in Google Workspace, IDEs, and banking apps.             │
    // └──────────────────────────────────────────────────────────────────┘
    final bool? confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => DeleteConfirmationDialog(noteTitle: noteTitle),
    );

    if (confirmed == true && mounted) {
      setState(() {
        _notes.removeAt(index);
      });

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.delete_sweep, color: Colors.white, size: 20),
                const SizedBox(width: 10),
                Expanded(child: Text('"$noteTitle" deleted')),
              ],
            ),
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 3),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      }
    }
  }

  // ─── Build ─────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Divine\'s Focus Board'),
        centerTitle: true,
        actions: [
          Tooltip(
            message: 'Supervised by Samiratu',
            child: Padding(
              padding: const EdgeInsets.only(right: 12),
              child: CircleAvatar(
                backgroundColor: cs.tertiaryContainer,
                radius: 16,
                child: Icon(
                  Icons.visibility,
                  size: 18,
                  color: cs.onTertiaryContainer,
                ),
              ),
            ),
          ),
        ],
      ),

      // ── FAB — triggers AddNoteDialog ───────────────────────────────
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addNote(context),
        tooltip: 'Add a new note',
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [
          // ── Interaction guide banner ────────────────────────────────
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [cs.primaryContainer, cs.tertiaryContainer],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.school_rounded,
                        size: 28, color: cs.onPrimaryContainer),
                    const SizedBox(width: 10),
                    Text(
                      'Stay focused, Divine!',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: cs.onPrimaryContainer,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _legendRow(Icons.touch_app, 'Tap a note to view details', cs),
                const SizedBox(height: 4),
                _legendRow(Icons.edit, 'Tap the pencil icon to edit', cs),
                const SizedBox(height: 4),
                _legendRow(Icons.touch_app_outlined, 'Long-press to delete', cs,
                    isDestructive: true),
                const SizedBox(height: 4),
                _legendRow(
                    Icons.add_circle_outline, 'Use the + button to add', cs),
              ],
            ),
          ),

          const SizedBox(height: 4),

          // ── Notes list or empty state ──────────────────────────────
          Expanded(
            child: _notes.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.sticky_note_2_outlined,
                          size: 72,
                          color: cs.outline.withValues(alpha: 0.4),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'All notes cleared',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Tap + to add a new note.',
                          style: TextStyle(fontSize: 14, color: cs.outline),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(top: 8, bottom: 80),
                    itemCount: _notes.length,
                    itemBuilder: (BuildContext context, int index) {
                      final icon = _noteIcons[index % _noteIcons.length];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 4,
                          ),
                          leading: CircleAvatar(
                            backgroundColor: cs.secondaryContainer,
                            child: Icon(
                              icon,
                              size: 22,
                              color: cs.onSecondaryContainer,
                            ),
                          ),
                          title: Text(
                            _notes[index],
                            style: const TextStyle(fontWeight: FontWeight.w500),
                          ),
                          subtitle: Text(
                            'Tap to view  /  Long press to delete',
                            style: TextStyle(
                              color: cs.outline,
                              fontSize: 12,
                            ),
                          ),
                          trailing: IconButton(
                            icon: Icon(Icons.edit_outlined, color: cs.primary),
                            tooltip: 'Edit note',
                            onPressed: () => _editNote(context, index),
                          ),
                          onTap: () => _viewDetail(context, index),
                          onLongPress: () => _confirmDelete(context, index),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  /// Builds a single legend row for the interaction guide banner.
  Widget _legendRow(
    IconData icon,
    String text,
    ColorScheme cs, {
    bool isDestructive = false,
  }) {
    return Row(
      children: [
        const SizedBox(width: 38),
        Icon(
          icon,
          size: 16,
          color: isDestructive
              ? cs.error
              : cs.onPrimaryContainer.withValues(alpha: 0.7),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: isDestructive
                ? cs.error
                : cs.onPrimaryContainer.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }
}
