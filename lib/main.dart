import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const LayoutScreen(),
    );
  }
}

class LayoutScreen extends StatelessWidget {
  const LayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Column and Row Layout",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 57, 142, 190),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              buildSmallContainer(Color.fromARGB(255, 145, 20, 170), "1"),
              buildSmallContainer(const Color.fromARGB(255, 179, 209, 9), "2"),
              buildSmallContainer(Colors.blue, "3"),
            ],
          ),

          Container(
            padding: const EdgeInsets.all(20),
            color: const Color.fromARGB(255, 55, 22, 204),
            child: const Text(
              "Large Container",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              buildSmallContainer(
                const Color.fromARGB(255, 173, 67, 6),
                "Left",
              ),
              buildSmallContainer(Colors.teal, "Right"),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildSmallContainer(Color color, String text) {
    return Container(
      width: 60,
      height: 60,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
