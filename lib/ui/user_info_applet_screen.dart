import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'welcome_screen.dart';

class UserInfoAppletScreen extends StatefulWidget {
  static const routeName = '/user-info';
  const UserInfoAppletScreen({super.key});

  @override
  State<UserInfoAppletScreen> createState() => _UserInfoAppletScreenState();
}

class _UserInfoAppletScreenState extends State<UserInfoAppletScreen> {
  final _nameCtrl = TextEditingController();
  final _ageCtrl = TextEditingController();
  String? _education;
  final _eduOptions = ['UK GCSE', 'A/L', 'Undergraduate', 'Postgraduate'];

  void _submit() {
    final name = _nameCtrl.text.trim();
    final age = _ageCtrl.text.trim();

    if (name.isEmpty || age.isEmpty || _education == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill out all fields before continuing')),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => WelcomeScreen(username: name)),
    );
  }

  void _skip() {
    Navigator.pushReplacementNamed(context, HomeScreen.routeName);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _ageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('A Few Quick Questions'),
        actions: [
          TextButton(
            onPressed: _skip,
            child: const Text('Skip', style: TextStyle(color: Colors.black)),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Let’s get to know you better!',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _ageCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Age',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _education,
              decoration: const InputDecoration(
                labelText: 'Education Level',
                border: OutlineInputBorder(),
              ),
              items: _eduOptions
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) => setState(() => _education = val),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _submit,
              child: const Text('Continue'),
            ),
          ],
        ),
      ),
    );
  }
}
