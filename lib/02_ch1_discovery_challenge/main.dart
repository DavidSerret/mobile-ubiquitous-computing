import 'package:flutter/material.dart';

void main() {
  runApp(const DiscoveryApp());
}

class DiscoveryApp extends StatelessWidget {
  const DiscoveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const DiscoveryPage(),
    );
  }
}

class DiscoveryPage extends StatefulWidget {
  const DiscoveryPage({super.key});

  @override
  State<DiscoveryPage> createState() => _DiscoveryPageState();
}

class _DiscoveryPageState extends State<DiscoveryPage> {
  int taps = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Discovery'),
        // CHANGE 2a: teal -> indigo. A darker colour keeps the white title readable.
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              // CHANGE 2b: school -> rocket_launch, to represent starting something new.
              Icons.rocket_launch,
              size: 72,
              // CHANGE 2c: icon colour matches the new AppBar colour for consistency.
              color: Colors.indigo,
            ),
            // CHANGE 3: gap 16 -> 32. More space separates the icon from the
            // greeting, so the screen reads in two clear blocks.
            const SizedBox(height: 32),
            const Text(
              // CHANGE 1: greeting replaced with our group name.
              'Hello from David & Mai!',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 12),
            Text(
              'Button taps: $taps',
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  // STRETCH: each tap adds 2 instead of 1 (0, 2, 4, 6...).
                  taps = taps + 2;
                });
              },
              child: const Text('Tap me'),
            ),
          ],
        ),
      ),
    );
  }
}
