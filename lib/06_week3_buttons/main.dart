import 'package:flutter/material.dart'; // Import Material widgets

void main() {
  runApp(const MyApp()); // Start the application
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); // Constructor

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Hide DEBUG banner

      home: Builder(                //create new buildcontext
        builder: (context) {        //receive new context to access scaffold messenger
          return Scaffold(
            appBar: AppBar(
              title: const Text('My Profile'),
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),

            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 45,
                      backgroundColor: Colors.blue,
                      child: Icon(
                        Icons.person,
                        size: 55,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Adib Baihaqi',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Software Engineering',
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
                      ),
                      child: const Column(
                        children: [
                          Row(
                            children: [
                              Icon(Icons.school, color: Colors.blue),
                              SizedBox(width: 15),
                              Text('Student ID: 123456'),
                            ],
                          ),

                          SizedBox(height: 20),

                          Row(
                            children: [
                              Icon(Icons.favorite, color: Colors.blue),
                              SizedBox(width: 15),
                              Text('Hobby: Running'),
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
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // NEW: ElevatedButton
                    ElevatedButton(
                      child: const Text('Contact Me'),

                      onPressed: () {       // thing to execute when button is click
                        ScaffoldMessenger.of(context).showSnackBar(    //mini popup
                          const SnackBar(
                            content: Text('Contact button clicked!'),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 10),

                    // NEW: OutlinedButton
                    OutlinedButton(
                      child: const Text('View Details'),

                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Viewing profile details'),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 10),

                    // NEW: TextButton
                    TextButton(
                      child: const Text('Learn More'),

                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('TextButton clicked'),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 10),

                    // NEW: IconButton
                    IconButton(
                      icon: const Icon(
                        Icons.favorite,
                        color: Colors.red,
                      ),

                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Favourite clicked!'),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 10),

                    // NEW: AlertDialog button
                    ElevatedButton(
                      child: const Text('Open Dialog'),

                      onPressed: () {
                        showDialog(       //pop up dialog
                          context: context,
                          builder: (dialogContext) {
                            return AlertDialog(
                              title: const Text('Confirmation'),
                              content: const Text(
                                'Do you want to contact this profile?',
                              ),
                              actions: [
                                TextButton(
                                  child: const Text('Cancel'),

                                  onPressed: () {
                                    Navigator.pop(dialogContext);           //close pop up
                                  },
                                ),
                                ElevatedButton(
                                  child: const Text('Confirm'),

                                  onPressed: () {
                                    Navigator.pop(dialogContext);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Contact confirmed!'),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            // NEW: FloatingActionButton
            floatingActionButton: FloatingActionButton(
              child: const Icon(Icons.add),

              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Add button clicked!'),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
