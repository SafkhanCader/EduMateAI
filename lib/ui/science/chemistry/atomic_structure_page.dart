import 'package:flutter/material.dart';

class AtomicStructurePage extends StatelessWidget {
  const AtomicStructurePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Atomic Structure')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text('Content for Atomic Structure...'),
      ),
    );
  }
}
