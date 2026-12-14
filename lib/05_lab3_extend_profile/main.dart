import 'package:flutter/material.dart';

// Accent colour: amber 700
const Color accent = Color(0xFFFFA000);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My Profile'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: Center(
          // Scrollable body
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Amber ring around the avatar
                  const CircleAvatar(
                    radius: 49,
                    backgroundColor: accent,
                    child: CircleAvatar(
                      radius: 45,
                      backgroundColor: Colors.blue,
                      child: Icon(
                        Icons.person,
                        size: 55,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'David M. Serret', // Name
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Software Engineering Student', // Subtitle
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(15),
                      // Soft shadow
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: const Column(
                      children: [
                        Row(
                          children: [
                            Icon(Icons.school, color: Colors.blue),
                            SizedBox(width: 15),
                            Text('Student ID: 52200126001'), // Student ID
                          ],
                        ),
                        SizedBox(height: 20),
                        Row(
                          children: [
                            Icon(Icons.favorite, color: Colors.blue),
                            SizedBox(width: 15),
                            Text('Hobby: Gym'), // Hobby
                          ],
                        ),
                        SizedBox(height: 20),
                        Row(
                          children: [
                            Icon(Icons.location_on, color: Colors.blue),
                            SizedBox(width: 15),
                            Text('Location: Kuala Lumpur'),
                          ],
                        ),
                        SizedBox(height: 20),
                        // New row 1: University
                        Row(
                          children: [
                            Icon(Icons.account_balance, color: accent),
                            SizedBox(width: 15),
                            Text('University: SDU → UniKL MIIT'),
                          ],
                        ),
                        SizedBox(height: 20),
                        // New row 2: Languages
                        Row(
                          children: [
                            Icon(Icons.translate, color: accent),
                            SizedBox(width: 15),
                            Text('Languages: Spanish, Catalan, English'),
                          ],
                        ),
                        SizedBox(height: 20),
                        // New row 3: Favourite subject
                        Row(
                          children: [
                            Icon(Icons.menu_book, color: accent),
                            SizedBox(width: 15),
                            Text('Favourite subject: Physics'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
