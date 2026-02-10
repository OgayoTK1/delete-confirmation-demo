# Divine's Focus Board  Flutter `AlertDialog` Showcase

A Flutter note-taking app that demonstrates **12 distinct `AlertDialog` constructor properties** across four dialogs. The app simulates a realistic **focus-session note board** — a productivity tool where students create, view, edit, and delete study notes — with every CRUD action surfaced through a purpose-built `AlertDialog` variant.

---

## Screenshots

| Home Screen | Add Note Dialog | Note Detail Dialog |
|:-----------:|:---------------:|:------------------:|
| ![Home]![home screen](https://github.com/user-attachments/assets/a5a5c2a1-b0d3-4d92-9518-8f2eb6c4fa3e)
 | ![Add](screenshots/![addtion note](https://github.com/user-attachments/assets/8141b677-2681-4a7d-be58-14ac19ee366c)


| Edit Note Dialog | Delete Confirmation Dialog |
|:----------------:|:-------------------------:|
| ![Edit](screenshots/![edit note](https://github.com/user-attachments/assets/d2fb40aa-c7a6-439a-a8c8-993f826af3c0)


---

## Real-World Use Case

The app mirrors a **student productivity board** — a simplified version of apps like Todoist, Google Keep, or Notion. Each dialog maps to an action users perform daily:

| Action | Dialog | Real-World Parallel |
|---|---|---|
| Add a study note | Add Note Dialog | Notion's quick-add modal |
| Read note details | Note Detail Dialog | Google Keep's card preview |
| Edit a note | Edit Note Dialog | Todoist's inline edit sheet |
| Delete a note | Delete Confirmation Dialog | Gmail's "Delete forever?" 

Every property choice is justified by a production UX pattern (Fitts's Law, visual hierarchy, accessibility).

---

## AlertDialog Properties — Detailed Attribute Notes

### Dialog 1: Delete Confirmation (Long-press a note)

| # | Property | Default Value | Custom Value | Visual Effect | Why a Developer Would Change It |
|---|----------|---------------|-------------|---------------|-------------------------------|
| 1 | `barrierDismissible` | `true` | `false` | Tapping the dark scrim outside the dialog does **not** close it; the user must press Cancel or Delete | For destructive actions (deleting data), accidental dismissal could leave the user unsure whether the action happened. Forces an explicit decision — a standard safety pattern in Google Workspace, IDEs, and banking apps |
| 2 | `shape` | `RoundedRectangleBorder` radius **28** | `RoundedRectangleBorder` radius **16** | Corners are tighter and sharper, giving a compact card-like feel | Many design systems (fintech, enterprise) use smaller radii for precision; ensures the dialog matches the product's visual language |
| 3 | `actionsAlignment` | `null` (end-aligned, buttons pushed right) | `MainAxisAlignment.spaceBetween` | Cancel is far-left, Delete is far-right, with maximum space between them | Reduces mis-tap risk per Fitts's Law — critical on mobile where touch targets are close together; recommended by Material guidelines for high-consequence confirmations |

### Dialog 2: Note Detail (Tap a note)

| # | Property | Default Value | Custom Value | Visual Effect | Why a Developer Would Change It |
|---|----------|---------------|-------------|---------------|-------------------------------|
| 4 | `backgroundColor` | `colorScheme.surfaceContainerHigh` | `colorScheme.primaryContainer` | Dialog surface takes on the primary container (branded) color instead of neutral grey | Colored dialogs signal different dialog types visually — an info dialog with brand color feels different from a warning dialog; apps like Duolingo and Headspace use this for mood reinforcement |
| 5 | `titleTextStyle` | `textTheme.headlineSmall` | Bold, `onPrimaryContainer` color, 20 px | Title uses custom weight, size, and color that contrasts with the colored background | When the dialog background changes, the default title may lack contrast; overriding ensures readability and matches the dialog's visual tone |
| 6 | `contentTextStyle` | `textTheme.bodyMedium` | 15 px, `onPrimaryContainer` at 85 % opacity, 1.5 line height | Body text appears slightly muted compared to the title while remaining legible against the colored background | Creates visual hierarchy inside the dialog — content supports the title without competing for attention; a core Material Design typography principle |

### Dialog 3: Add Note (FAB + button)

| # | Property | Default Value | Custom Value | Visual Effect | Why a Developer Would Change It |
|---|----------|---------------|-------------|---------------|-------------------------------|
| 7 | `contentPadding` | `EdgeInsets.fromLTRB(24, 20, 24, 24)` | `EdgeInsets.fromLTRB(24, 8, 24, 0)` | Reduced padding keeps the text field snug under the title without excessive whitespace | Dialogs with interactive inputs need compact padding to avoid the "floating in space" look; apps like Notion and Todoist use compact quick-entry layouts |
| 8 | `scrollable` | `false` | `true` | Content wraps in a `SingleChildScrollView` so the dialog scrolls if the keyboard pushes content up | On smaller devices the soft keyboard can obscure dialog content; scrollable ensures users can always reach input fields |
| 9 | `elevation` | `6.0` | `12.0` | Deeper, more prominent shadow giving a stronger sense of depth and separation from the background | Higher elevation draws attention to the dialog for creation workflows; establishes clear visual hierarchy between the dialog and dimmed content behind it |

### Dialog 4: Edit Note (Pencil icon)

| # | Property | Default Value | Custom Value | Visual Effect | Why a Developer Would Change It |
|---|----------|---------------|-------------|---------------|-------------------------------|
| 10 | `insetPadding` | `EdgeInsets.symmetric(h: 40, v: 24)` | `EdgeInsets.symmetric(h: 20, v: 24)` | Dialog stretches wider — the default 40 px side margin is halved to 20 px | Edit forms benefit from more horizontal space so text doesn't wrap excessively; messaging and note apps use wider dialogs for text input |
| 11 | `clipBehavior` | `Clip.none` | `Clip.antiAliasWithSaveLayer` | Content that overflows rounded corners is clipped with anti-aliasing — no visual bleeding | When a dialog has custom shape + elements touching edges (colored headers, filled text fields), `Clip.none` lets content overflow corners; `antiAliasWithSaveLayer` produces polished results |
| 12 | `actionsPadding` | `EdgeInsets.zero` | `EdgeInsets.fromLTRB(16, 8, 16, 16)` | Consistent spacing around action buttons, pushed inward from edges with breathing room above | Fine-grained control over button placement — especially useful when buttons differ in size or when default spacing doesn't match the design spec |

---

## Project Structure

```
lib/
├── main.dart                              # App entry point & Material 3 theme
├── screens/
│   └── home_screen.dart                   # Main screen with note list & dialog launchers
└── widgets/
    ├── add_note_dialog.dart               # contentPadding · scrollable · elevation
    ├── delete_confirmation_dialog.dart    # shape · actionsAlignment (+ barrierDismissible)
    ├── edit_note_dialog.dart              # actionsPadding · insetPadding · clipBehavior
    └── note_detail_dialog.dart            # backgroundColor · titleTextStyle · contentTextStyle
```

---

## Getting Started

### Prerequisites

- Flutter SDK **≥ 3.6.0**
- Dart SDK (bundled with Flutter)
- An Android/iOS emulator or physical device

### Installation & Run

```bash
# 1. Clone the repository
git clone <repo-url>
cd alert_dialog

# 2. Install dependencies
flutter pub get

# 3. Launch on a connected device or emulator
flutter run
```

---

## How to Use

| Gesture | Action | Dialog Opened |
|---|---|---|
| **Tap** a note card | View details | Note Detail Dialog |
| **Tap the pencil icon** | Edit the note | Edit Note Dialog |
| **Long-press** a note card | Delete the note | Delete Confirmation Dialog |
| **Tap the + FAB** | Add a new note | Add Note Dialog |

A floating snackbar confirms every successful add, edit, or delete action.

---

## Key Highlights

- **Material 3** theming with `colorSchemeSeed: Colors.indigo`
- All **12 properties are unique** across the four dialogs — zero repetition
- Every property has a **detailed in-code comment block** covering:
  - Default value
  - Custom value used
  - Visual effect on the UI
  - Real-world UX rationale
- Clean **widget separation** — each dialog is its own reusable `StatelessWidget`/`StatefulWidget`
- Responsive **empty-state UI** when all notes are deleted
- **Snackbar feedback** on every CRUD action

---

## Commit History

This repo uses **meaningful, incremental commits** describing what was built at each stage (e.g., "Add DeleteConfirmationDialog with shape & actionsAlignment", "Implement AddNoteDialog with contentPadding, scrollable, elevation"). Each commit message references the properties demonstrated.

---

## Tech Stack

| Component | Detail |
|---|---|
| Framework | Flutter |
| Language | Dart |
| Design System | Material Design 3 |
| Min SDK | Dart ≥ 3.6.0 |

---

## License

This project is for educational purposes.
