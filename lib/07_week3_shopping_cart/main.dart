import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp()); 
}


class MyApp extends StatefulWidget {              //create class for statefull widget
  const MyApp({super.key}); // Constructor

  @override
  State<MyApp> createState() => _MyAppState();
}                                                       //for statefull widget

class _MyAppState extends State<MyApp> {          //class for ui and logic
  int quantity = 1; // Initial quantity
  double price = 25.00; // Price per item

  @override
  Widget build(BuildContext context) {       
    return MaterialApp(
      debugShowCheckedModeBanner: false, 
      home: Scaffold(
        appBar: AppBar( 
          title: const Text('Mini Shopping Cart'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),

        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // Product information
              const Icon(Icons.coffee, size: 80, color: Colors.brown),
              const Text('Coffee Mug', style: TextStyle(fontSize: 24)),
              Text('RM ${price.toStringAsFixed(2)} / unit'),      ////change number to string with 2 decimal place //need string to display

              const SizedBox(height: 30),

              // Quantity buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove_circle, color: Colors.red),
                    onPressed: () {
                      if (quantity > 0) {
                        setState(() {   //"State represents the current data or condition of a widget data can change based on user interactions
                          quantity--;   
                        });
                      }
                    },
                  ),

                  Text('$quantity', style: const TextStyle(fontSize: 24)),  //string interpolation

                  IconButton(
                    icon: const Icon(Icons.add_circle, color: Colors.green),
                    onPressed: () {
                      setState(() {
                        quantity++;
                      });
                    },
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Calculate total price
              Text(
                'Total: RM ${(quantity * price).toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 22)),
              
              const SizedBox(height: 20),

              // Checkout button (with Builder fix)
              Builder(
                builder: (pageContext) {
                  return ElevatedButton(
                    onPressed: quantity == 0
                        ? null
                        : () {
                            showDialog(
                              context: pageContext,
                              builder: (dialogContext) {
                                return AlertDialog(
                                  title: const Text('Order Successful!'),
                                  content: Text(
                                    'Quantity: $quantity\n'
                                    'Total: RM ${(quantity * price).toStringAsFixed(2)}',
                                  ),
                                  actions: [
                                    TextButton(
                                      child: const Text('OK'),
                                      onPressed: () {
                                        Navigator.pop(dialogContext);
                                        setState(() {
                                          quantity = 0;
                                        });
                                      },
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                    child: const Text('Checkout'),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
