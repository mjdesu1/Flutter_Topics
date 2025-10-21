import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Layout Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MyHomePage(title: 'Example UI Structure'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  final String title;

  const MyHomePage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    // Get screen width for MediaQuery example
    var screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Example 1: Column & Row Structure ---
            const Text(
              "1. Column and Row Example",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Column(
              children: [
                const Text("Title"),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.star, color: Colors.amber),
                    SizedBox(width: 8),
                    Text("Rating: 4.5"),
                  ],
                ),
              ],
            ),
            const Divider(),

            // --- Example 2: Container ---
            const Text(
              "2. Container Example",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.blueAccent,
              child: const Text(
                "Hello Flutter!",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
            const Divider(),

            // --- Example 3: Padding ---
            const Text(
              "3. Padding Example",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: const Text("Flutter Layout Example"),
            ),
            const Divider(),

            // --- Example 4: Align ---
            const Text(
              "4. Align Example",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Container(
              height: 100,
              color: Colors.grey[200],
              child: const Align(
                alignment: Alignment.bottomRight,
                child: Icon(Icons.check_circle, color: Colors.green, size: 50),
              ),
            ),
            const Divider(),

            // --- Example 5: Row and Column with MainAxisAlignment ---
            const Text(
              "5. Row and Column Properties",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text("Name: John"),
                Text("Age: 25"),
              ],
            ),
            const Divider(),

            // --- Example 6: Stack and Positioned ---
            const Text(
              "6. Stack and Positioned Example",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Stack(
              children: [
                Container(color: Colors.blue, width: 200, height: 200),
                const Positioned(
                  top: 20,
                  left: 20,
                  child: Text(
                    "Overlay",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ],
            ),
            const Divider(),

            // --- Example 7: MediaQuery Responsive Container ---
            const Text(
              "7. MediaQuery Example (Responsive Width)",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Container(
              width: screenWidth * 0.9,
              color: Colors.orange,
              padding: const EdgeInsets.all(12),
              child: const Text("Responsive Container"),
            ),
            const Divider(),

            // --- Example 8: LayoutBuilder ---
            const Text(
              "8. LayoutBuilder Example",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > 600) {
                  return const Text("Tablet Layout",
                      style: TextStyle(color: Colors.green));
                } else {
                  return const Text("Mobile Layout",
                      style: TextStyle(color: Colors.red));
                }
              },
            ),
            const Divider(),

            // --- Example 9: OrientationBuilder ---
            const Text(
              "9. OrientationBuilder Example",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            OrientationBuilder(
              builder: (context, orientation) {
                return orientation == Orientation.portrait
                    ? const Column(
                        children: [
                          Icon(Icons.phone_android),
                          Text("Portrait Mode"),
                        ],
                      )
                    : const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.tablet),
                          SizedBox(width: 10),
                          Text("Landscape Mode"),
                        ],
                      );
              },
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
