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

## Behaviour

The login fields start empty. The registered data is passed to `LoginPage` only to check the credentials, not to fill in the form, so the user types the email and password again.

## Note

This is a learning example. The password is passed as a plain `String` and checked locally, with no real authentication or storage.

## Screenshots

**Registration form filled in**

<img src="img/01_registration.png" width="300">

**Empty field: "Please fill in all fields."**

<img src="img/02_register_error.png" width="300">

**Login page**

<img src="img/03_login.png" width="300">

**Wrong password: "Invalid email or password."**

<img src="img/04_login_error.png" width="300">

**Home page after a successful login**

<img src="img/05_home.png" width="300">

**Login page again after Logout**

<img src="img/06_after_logout.png" width="300">

## Run

```bash
flutter run -t lib/10_week5_navigation/main.dart
```
