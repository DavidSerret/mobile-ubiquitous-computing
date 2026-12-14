# 09 · Week 4: Forms and Validation

A student registration form with input validation. The mini lab task was to add a required Student ID field.

## Changes for the mini lab

- New `TextField` for Student ID, with its own `TextEditingController`
- Empty Student ID shows the SnackBar "Please enter your Student ID."
- The success dialog shows the Student ID
- Clear empties the field, and `dispose()` releases its controller

## Validation

| Input | Result |
|---|---|
| Student ID empty | "Please enter your Student ID." |
| Any other field empty | "Please fill in all fields." |
| Age not a positive number | "Please enter a valid age." |
| All valid | Dialog with the details (password not shown) |

## Concepts

- `TextField`, `InputDecoration` and keyboard types
- `TextEditingController`, `.text`, `.trim()`, `.clear()` and `dispose()`
- `int.tryParse()`
- Showing and hiding the password with `obscureText`

## Screenshots

**Empty form**

<img src="img/01_form.png" width="300">

**Form filled in**

<img src="img/02_filled.png" width="300">

**Registration Successful dialog**

<img src="img/03_dialog.png" width="300">

## Run

```bash
flutter run -t lib/09_week4_student_id/main.dart
```
