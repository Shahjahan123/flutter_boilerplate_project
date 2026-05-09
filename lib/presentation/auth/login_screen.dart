import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:waitfree_tdm/core/theme/app_colors.dart';
import 'package:waitfree_tdm/core/providers/repository_providers.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  void _login(String email) async {
    setState(() => _isLoading = true);
    final user = await ref.read(authRepositoryProvider).login(email, 'password');
    setState(() => _isLoading = false);

    if (user != null) {
      if (user.id == 'd1') {
        context.go('/doctor');
      } else if (user.id == 'a1') {
        context.go('/assistant');
      } else {
        context.go('/patient');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 60),
              Text('Welcome Back!', style: Theme.of(context).textTheme.displayLarge),
              const SizedBox(height: 10),
              Text('Log in to continue managing your health.', style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 40),
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(
                  hintText: 'Email Address',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  hintText: 'Password',
                  prefixIcon: Icon(Icons.lock_outline),
                ),
              ),
              const SizedBox(height: 40),
              if (_isLoading)
                const Center(child: CircularProgressIndicator())
              else
                ElevatedButton(
                  onPressed: () => _login(_emailController.text),
                  child: const Text('Log In'),
                ),
              const SizedBox(height: 40),
              const Center(child: Text('OR LOGIN AS (Demo Only)')),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _DemoLoginButton(label: 'Doctor', color: Colors.blue, onTap: () => _login('doctor@waitfree.com')),
                  _DemoLoginButton(label: 'Assistant', color: Colors.orange, onTap: () => _login('assistant@waitfree.com')),
                  _DemoLoginButton(label: 'Patient', color: Colors.green, onTap: () => _login('patient@waitfree.com')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DemoLoginButton extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _DemoLoginButton({required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color),
        ),
        child: Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
