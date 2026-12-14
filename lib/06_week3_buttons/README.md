# 06 · Week 3 Part 1: Buttons and Feedback

The profile screen with every main type of Flutter button added. Each button gives feedback with a SnackBar, and one opens a confirmation dialog.

## Buttons

| Button | Action |
|---|---|
| `ElevatedButton` "Contact Me" | SnackBar |
| `OutlinedButton` "View Details" | SnackBar |
| `TextButton` "Learn More" | SnackBar |
| `IconButton` (heart) | SnackBar |
| `ElevatedButton` "Open Dialog" | `AlertDialog` with Cancel and Confirm |
| `FloatingActionButton` | SnackBar |

## Notes

`ScaffoldMessenger.of(context)` and `showDialog` need a context that sits below `MaterialApp`. The `Scaffold` is built inside a `Builder` to get that context.

## Concepts

- `onPressed` callbacks
- `SnackBar` with `ScaffoldMessenger`
- `showDialog`, `AlertDialog` and `Navigator.pop`

## Screenshots

**Profile with buttons**

<img src="img/01_profile_buttons.png" width="300">

**SnackBar after "Contact Me"**

<img src="img/02_snackbar.png" width="300">

**Confirmation dialog**

<img src="img/03_dialog.png" width="300">

## Run

```bash
flutter run -t lib/06_week3_buttons/main.dart
```
