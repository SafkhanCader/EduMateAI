// lib/ui/reset_password_screen.dart

import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatefulWidget {
  static const routeName = '/reset-password';
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen>
    with SingleTickerProviderStateMixin {
  final _emailCtrl = TextEditingController();
  String? _error;
  bool _loading = false;

  late final AnimationController _capController;

  @override
  void initState() {
    super.initState();
    _capController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _capController.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  Future<void> _sendLink() async {
    setState(() {
      _error = null;
      _loading = true;
    });

    await Future.delayed(const Duration(seconds: 1));

    if (_emailCtrl.text.trim().isEmpty) {
      setState(() {
        _error = 'Please enter your email';
        _loading = false;
      });
      return;
    }

    if (!mounted) return;
    setState(() => _loading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Reset link sent')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reset Password')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              SizedBox(
                width: 100,
                height: 100,
                child: AnimatedBuilder(
                  animation: _capController,
                  builder: (_, child) => Transform.rotate(
                    angle: _capController.value * 2 * 3.1416,
                    child: child,
                  ),
                  child: const Icon(
                    Icons.school,
                    size: 100,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              if (_error != null)
                Text(_error!, style: const TextStyle(color: Colors.red)),

              TextField(
                controller: _emailCtrl,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _loading ? null : _sendLink,
                  child: _loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Send reset link'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
