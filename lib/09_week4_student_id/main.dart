import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp()); // Start the Flutter app
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Registration',
      home: const RegistrationPage(), // Show registration screen
    );
  }
}

// StatefulWidget is needed because password visibility
// and displayed feedback can change.
class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  // Controllers store text entered by the user.
  final TextEditingController studentIdController =
      TextEditingController(); // New: stores the Student ID
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool hidePassword = true; // Password is hidden at first

  // Show a short message at the bottom of the screen.
  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  // Check the input and display a summary.
  void registerStudent() {
    String studentId = studentIdController.text.trim();
    String name = nameController.text.trim();
    String email = emailController.text.trim();
    String ageText = ageController.text.trim();
    String password = passwordController.text;

    // New: Student ID is required.
    if (studentId.isEmpty) {
      showMessage('Please enter your Student ID.');
      return; // Stop when the Student ID is missing
    }

    // The other four fields must also have a value.
    if (name.isEmpty ||
        email.isEmpty ||
        ageText.isEmpty ||
        password.trim().isEmpty) {
      showMessage('Please fill in all fields.');
      return; // Stop when an input is missing
    }

    // tryParse returns null for invalid numbers.
    int? age = int.tryParse(ageText);
    if (age == null || age <= 0) {
      showMessage('Please enter a valid age.');
      return; // Stop when age is invalid
    }

    // Display submitted details in a popup.
    // Never display the user's password in the summary.
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Registration Successful'),
          content: Text(
            'Student ID: $studentId\n' // New: show the Student ID
            'Name: $name\n'
            'Email: $email\n'
            'Age: $age',
          ),
          actions: [
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.pop(dialogContext); // Close popup
              },
            ),
          ],
        );
      },
    );
  }

  // Remove all input and reset password visibility.
  void clearForm() {
    studentIdController.clear(); // New: clear the Student ID
    nameController.clear();
    emailController.clear();
    ageController.clear();
    passwordController.clear();
    setState(() {
      hidePassword = true; // Hide password again
    });
  }

  @override
  void dispose() {
    // Release controller resources when page is removed.
    studentIdController.dispose(); // New: release the Student ID controller
    nameController.dispose();
    emailController.dispose();
    ageController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Registration'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        // Prevent overflow when the keyboard appears.
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Create Your Profile',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

              // New input: Student ID
              TextField(
                controller: studentIdController,
                decoration: const InputDecoration(
                  labelText: 'Student ID',
                  hintText: 'Enter your student ID',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              // Student's name
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  hintText: 'Enter your name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              // Email address
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email Address',
                  hintText: 'Enter your email',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              // Age
              TextField(
                controller: ageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Age',
                  hintText: 'Enter your age',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              // Password
              TextField(
                controller: passwordController,
                obscureText: hidePassword,
                decoration: InputDecoration(
                  labelText: 'Password',
                  hintText: 'Enter your password',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(
                      hidePassword ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        // Switch between hidden and visible.
                        hidePassword = !hidePassword;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Place two buttons next to each other.
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      child: const Text('Clear'),
                      onPressed: clearForm,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      child: const Text('Register'),
                      onPressed: registerStudent,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
