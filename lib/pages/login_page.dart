import 'package:flutter/material.dart';

import '../widgets/login_form.dart';
import '../services/local_auth_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isLoading = false;

  void _handleLogin(String email, String password, bool rememberMe) async {
    setState(() => _isLoading = true);

    try {
      final result = await LocalAuthService.login(email.trim(), password);

      if (result['success'] == true) {
        if (!context.mounted) return;
        Navigator.pushReplacementNamed(context, '/dashboard');
      } else {
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result['message'] ?? 'Login failed')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: LoginForm(onLogin: _handleLogin, isLoading: _isLoading),
      ),
    );
  }
}
