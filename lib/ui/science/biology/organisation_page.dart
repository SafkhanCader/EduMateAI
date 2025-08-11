import 'package:flutter/material.dart';

class OrganisationPage extends StatelessWidget {
  const OrganisationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Organisation')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text('Content for Organisation...'),
      ),
    );
  }
}
