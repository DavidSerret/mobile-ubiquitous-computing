# 05 · Lab 3: Extend Profile

The profile screen from the previous exercise, extended with my own details and a personal style.

## What changed

- Name, subtitle, student ID and hobby replaced with my own data
- Amber accent colour (`0xFFFFA000`), used as a ring around the avatar and on the new icons
- Three new rows: university, languages and favourite subject
- Soft shadow under the information box (`BoxShadow`)
- `SingleChildScrollView`, so the screen scrolls on small devices instead of overflowing

## Concepts

- Nested `CircleAvatar` for a ring effect
- `BoxShadow` inside `BoxDecoration`
- `SingleChildScrollView`

## Screenshots

**Before**

<img src="img/01_before.png" width="300">

**After**

<img src="img/02_after.png" width="300">

**Running on the Android emulator**

<img src="img/03_android.png" width="300">

## Run

```bash
flutter run -t lib/05_lab3_extend_profile/main.dart
```
