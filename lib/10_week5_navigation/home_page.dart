import 'package:flutter/material.dart';
import 'login_page.dart'; // Import LoginPage for the Logout button.

class HomePage extends StatelessWidget {
  // Receive student information.
  final String studentName; // Instance variable to store data.
  final String studentEmail;
  final int studentAge;
  final String studentPassword;

  const HomePage({
    // Constructor to receive data from the Login Page.
    super.key,
    required this.studentName,
    required this.studentEmail,
    required this.studentAge,
    required this.studentPassword,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 30),

              // Student profile icon.
              const CircleAvatar(
                radius: 50,
                backgroundColor: Colors.blue,
                child: Icon(
                  Icons.person,
                  size: 60,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 20),

              // Display student name.
              Text(
                'Welcome, $studentName!',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Login Successful',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.green,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'Student Information',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // Display the student's name.
              Row(
                children: [
                  const Icon(Icons.person),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text('Name: $studentName'),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Display student email.
              Row(
                children: [
                  const Icon(Icons.email),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text('Email: $studentEmail'),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Display student age.
              Row(
                children: [
                  const Icon(Icons.calendar_today),
                  const SizedBox(width: 10),
                  Text('Age: $studentAge years old'),
                ],
              ),

              const SizedBox(height: 30),

              // Logout button.
              ElevatedButton(
                onPressed: () {
                  // Open a new page and replace the current page.
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return LoginPage(
                          registeredName: studentName, // Pass data back.
                          registeredEmail: studentEmail,
                          registeredAge: studentAge,
                          registeredPassword: studentPassword,
                        );
                      },
                    ),
                  );
                },
                child: const Text('Logout'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
