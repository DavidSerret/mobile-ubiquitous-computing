import 'package:flutter/material.dart';

// Import the home page.
import 'home_page.dart'; // Open the Home Page after a successful login.

part 'login_page_state.dart'; // Connect the login state file to the same library.

class LoginPage extends StatefulWidget {
  // Receive data from Registration Page.
  final String registeredName;
  final String registeredEmail;
  final int registeredAge;
  final String registeredPassword;

  // Constructor with required parameters.
  const LoginPage({
    super.key,
    required this.registeredName,
    required this.registeredEmail,
    required this.registeredAge,
    required this.registeredPassword,
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}
