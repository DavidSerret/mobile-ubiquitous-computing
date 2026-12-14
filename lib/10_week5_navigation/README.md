# 10 · Week 5: Navigation and Data Passing

A three-screen app (Registration, Login and Home), split across several Dart files. Data typed on the first screen is passed to the next ones through constructors.

## Files

| File | Responsibility |
|---|---|
| `main.dart` | Starts the app and opens the Registration page |
| `registration_page.dart` | `RegistrationPage` widget |
| `registration_page_state.dart` | Registration input, validation and UI |
| `login_page.dart` | `LoginPage` widget, receives the registered data |
| `login_page_state.dart` | Login input, validation and UI |
| `home_page.dart` | Shows the student's details and handles logout |

`part` and `part of` join each page with its state file, so the page can use the private `_...State` class.

## Navigation

| Method | Used for |
|---|---|
| `Navigator.push` | Registration to Login |
| `Navigator.pushReplacement` | Login to Home, and Home to Login (logout) |
| `Navigator.pop` | Login back to Registration |

## Note

This is a learning example. The password is passed as a plain `String` and checked locally, with no real authentication or storage.

## Run

```bash
flutter run -t lib/10_week5_navigation/main.dart
```
