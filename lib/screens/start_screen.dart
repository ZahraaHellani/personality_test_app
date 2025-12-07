import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  final void Function() startTest;

  const StartScreen(this.startTest, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Discover Your Personality Type!',
            style: TextStyle(
              fontSize: 26,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          const Text(
            '💖\t🗺\n📅\t🧠',
            style: TextStyle(
              fontSize: 40,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: startTest,
            child: const Text('Start Test'),
          ),
        ],
      ),
    );
  }
}
