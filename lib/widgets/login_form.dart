import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class LoginForm extends StatefulWidget {
  final void Function(String email, String password, bool rememberMe) onLogin;
  final bool isLoading;

  const LoginForm({super.key, required this.onLogin, this.isLoading = false});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _rememberMe = false;
  bool _showPassword = false;

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      widget.onLogin(
        _emailController.text.trim(),
        _passwordController.text,
        _rememberMe,
      );
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;

    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 40),

          // 🔒 Padlock icon in center
          const Icon(Icons.lock, size: 60, color: Colors.grey),
          const SizedBox(height: 20),

          // Email field
          TextFormField(
            controller: _emailController,
            decoration: InputDecoration(
              labelText: locale.email,
              prefixIcon: const Icon(Icons.email),
              border: const OutlineInputBorder(),
            ),
            keyboardType: TextInputType.emailAddress,
            validator: (value) => value != null && value.contains('@')
                ? null
                : locale.errInvalidEmail,
          ),
          const SizedBox(height: 16),

          // Password field
          TextFormField(
            controller: _passwordController,
            decoration: InputDecoration(
              labelText: locale.password,
              prefixIcon: const Icon(Icons.lock),
              suffixIcon: IconButton(
                icon: Icon(
                  _showPassword ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () => setState(() => _showPassword = !_showPassword),
              ),
              border: const OutlineInputBorder(),
            ),
            obscureText: !_showPassword,
            validator: (value) => value != null && value.length >= 6
                ? null
                : locale.errShortPassword,
          ),
          const SizedBox(height: 16),

          // Remember Me & Forgot Password
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Checkbox(
                    value: _rememberMe,
                    onChanged: widget.isLoading
                        ? null
                        : (value) =>
                              setState(() => _rememberMe = value ?? false),
                  ),
                  Text(locale.rememberMe),
                ],
              ),
              TextButton(
                onPressed: widget.isLoading ? null : () {},
                child: Text(locale.forgotPassword),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Login Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: widget.isLoading ? null : _submit,
              child: widget.isLoading
                  ? const CircularProgressIndicator.adaptive()
                  : Text(locale.login),
            ),
          ),

          const SizedBox(height: 16),

          // Sign Up
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(locale.dontHaveAccount),
              TextButton(
                onPressed: widget.isLoading ? null : () {},
                child: Text(locale.signUp),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
