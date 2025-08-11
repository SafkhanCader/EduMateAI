// lib/ui/login_screen.dart

import 'package:flutter/material.dart';
import 'signup_screen.dart';
import 'reset_password_screen.dart';
import 'user_info_applet_screen.dart';


class LoginScreen extends StatefulWidget {
  static const routeName = '/login';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  // Controllers for email/password
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  // State
  String? _error;
  bool _loading = false;

  // Animation controller for the rotating cap icon
  late final AnimationController _capController;

  @override
  void initState() {
    super.initState();
    _capController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(); // continuously rotate
  }

  @override
  void dispose() {
    _capController.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    setState(() {
      _error = null;
      _loading = true;
    });

    // Dummy auth: accept any non-empty email/password
    await Future.delayed(const Duration(seconds: 1));
    if (_emailCtrl.text.trim().isEmpty || _passwordCtrl.text.isEmpty) {
      setState(() {
        _error = 'Please enter email and password';
        _loading = false;
      });
      return;
    }

    // On success, navigate
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, UserInfoAppletScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // Rotating, black graduation cap icon
              SizedBox(
                width: 100,
                height: 100,
                child: AnimatedBuilder(
                  animation: _capController,
                  builder: (context, child) {
                    return Transform.rotate(
                      angle: _capController.value * 2 * 3.1416,
                      child: child,
                    );
                  },
                  child: const Icon(
                    Icons.school,       // mortarboard-like icon
                    size: 100,
                    color: Colors.black,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Error message (if any)
              if (_error != null)
                Text(_error!, style: const TextStyle(color: Colors.red)),

              // Email field
              TextField(
                controller: _emailCtrl,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
              ),

              const SizedBox(height: 16),

              // Password field
              TextField(
                controller: _passwordCtrl,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
              ),

              const SizedBox(height: 24),

              // Login button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _loading ? null : _login,
                  child: _loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Login'),
                ),
              ),

              const SizedBox(height: 12),

              // Forgot / Sign up
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pushNamed(
                        context, ResetPasswordScreen.routeName),
                    child: const Text('Forgot password?'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pushNamed(
                        context, SignupScreen.routeName),
                    child: const Text('Sign up'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
