import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'dart:math';
import 'home_screen.dart';

class WelcomeScreen extends StatefulWidget {
  final String username;

  const WelcomeScreen({super.key, required this.username});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  late final ConfettiController _leftConfettiController;
  late final ConfettiController _rightConfettiController;

  @override
  void initState() {
    super.initState();
    _leftConfettiController =
        ConfettiController(duration: const Duration(seconds: 3));
    _rightConfettiController =
        ConfettiController(duration: const Duration(seconds: 3));

    // Automatically start celebration on screen load
    _leftConfettiController.play();
    _rightConfettiController.play();
  }

  @override
  void dispose() {
    _leftConfettiController.dispose();
    _rightConfettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Welcome")),
      body: Stack(
        children: [
          // Main content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Hi, ${widget.username}!',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Happy Learning!',
                  style: TextStyle(
                    fontSize: 22,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 32),
                ElevatedButton.icon(
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text("Go to Home"),
                  onPressed: () {
                    Navigator.pushReplacementNamed(
                        context, HomeScreen.routeName);
                  },
                ),
              ],
            ),
          ),

          // Left-side celebration
          Align(
            alignment: Alignment.centerLeft,
            child: ConfettiWidget(
              confettiController: _leftConfettiController,
              blastDirection: pi / 4, // 45° upward-right
              emissionFrequency: 0.06,
              numberOfParticles: 15,
              maxBlastForce: 15,
              minBlastForce: 8,
              gravity: 0.3,
              shouldLoop: false,
              colors: const [
                Colors.red,
                Colors.green,
                Colors.blue,
                Colors.orange,
                Colors.purple
              ],
            ),
          ),

          // Right-side celebration
          Align(
            alignment: Alignment.centerRight,
            child: ConfettiWidget(
              confettiController: _rightConfettiController,
              blastDirection: 3 * pi / 4, // 135° upward-left
              emissionFrequency: 0.06,
              numberOfParticles: 15,
              maxBlastForce: 15,
              minBlastForce: 8,
              gravity: 0.3,
              shouldLoop: false,
              colors: const [
                Colors.red,
                Colors.green,
                Colors.blue,
                Colors.orange,
                Colors.purple
              ],
            ),
          ),
        ],
      ),
    );
  }
}
