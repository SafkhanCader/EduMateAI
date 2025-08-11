import 'package:flutter/material.dart';

class EnergyPage extends StatelessWidget {
  const EnergyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Energy')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text('Content for Energy...'),
      ),
    );
  }
}
