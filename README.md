# Mobile and Ubiquitous Computing (ISB26603)

Flutter and Dart coursework from the Mobile and Ubiquitous Computing course at UniKL MIIT, Kuala Lumpur (exchange semester, October 2026). Each folder in `lib/` is a separate exercise with its own README.

## Exercises

| # | Exercise | Topics |
|---|---|---|
| 01 | [First Flutter app](lib/01_first_app/) | Project setup, `MaterialApp`, `Scaffold` |
| 02 | [Chapter 1 discovery challenge](lib/02_ch1_discovery_challenge/) | `StatefulWidget`, `setState()` |
| 03 | [Widget structure](lib/03_widget_structure/) | Widget tree, `StatelessWidget` |
| 04 | [Layout and styling](lib/04_layout_and_styling/) | `Column`, `Row`, `Container` |
| 05 | [Lab 3: Extend profile](lib/05_lab3_extend_profile/) | Custom styling, `BoxShadow`, scrolling |
| 06 | [Week 3: Buttons](lib/06_week3_buttons/) | Button types, `SnackBar`, `AlertDialog` |
| 07 | [Week 3: Mini shopping cart](lib/07_week3_shopping_cart/) | State, disabled buttons |
| 08 | [Assignment: Attendance tracker](lib/08_assignment_attendance_tracker/) | Own design, state, dialogs |
| 09 | [Week 4: Forms and validation](lib/09_week4_student_id/) | `TextField`, controllers, validation |
| 10 | [Week 5: Navigation](lib/10_week5_navigation/) | Multiple screens, data passing |

## Running an exercise

All exercises share one Flutter project. Pick the entry file with `-t`:

```bash
flutter pub get
flutter run -t lib/08_assignment_attendance_tracker/main.dart
```

To run in a browser instead of an emulator:

```bash
flutter run -d chrome -t lib/08_assignment_attendance_tracker/main.dart
```

## Tools

Flutter, Dart, VS Code, Android Emulator (Pixel 8)

## Author

David Mateos-Cañero Serret
