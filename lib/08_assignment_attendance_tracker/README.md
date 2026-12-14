# 08 · Assignment: Student Attendance Tracker

Course assignment (10%). An app to record how many students are present and absent in a class. The interface is my own design, made in Figma first and then built in Flutter.

## Features

- Separate Present and Absent counters, each with labelled `+` and `-` buttons
- Total students calculated from both counters
- Counters cannot go below 0
- "View summary" opens a dialog with the three values
- "Reset attendance" sets everything back to 0
- Today's date shown above the cards
- Content width limited to 440 px, so it also looks right on wide screens

## Concepts

- Two state variables and a getter (`totalStudents`)
- `setState()` in every action
- Reusable widget methods (`_counterCard`, `_counterButton`, `_totalCard`)
- `Stack` and `Positioned` for the background shapes
- Custom `AlertDialog`

## Screenshots

**Initial screen**

<img src="img/01_initial.png" width="300">

**5 present, 2 absent**

<img src="img/02_updated.png" width="300">

**Summary dialog**

<img src="img/03_summary.png" width="300">

**After reset**

<img src="img/04_after_reset.png" width="300">

## Run

```bash
flutter run -t lib/08_assignment_attendance_tracker/main.dart
```
