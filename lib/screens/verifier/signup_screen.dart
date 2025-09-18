import 'package:flutter/material.dart';
import 'package:credo/models/user.dart';
import 'package:credo/services/api_service.dart';
import 'package:credo/widgets/modern_card.dart';

class VerifierSignupScreen extends StatefulWidget {
  const VerifierSignupScreen({super.key});

  @override
  State<VerifierSignupScreen> createState() => _VerifierSignupScreenState();
}

class _VerifierSignupScreenState extends State<VerifierSignupScreen> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _company = TextEditingController();
  final TextEditingController _brn = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirm = TextEditingController();
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verifier Signup')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ModernCard(
          title: 'Create Verifier Account',
          icon: Icons.verified_outlined,
          child: Column(
            children: [
              TextField(controller: _name, decoration: const InputDecoration(labelText: 'Full Name')),
              const SizedBox(height: 8),
              TextField(controller: _company, decoration: const InputDecoration(labelText: 'Company Name')),
              const SizedBox(height: 8),
              TextField(controller: _brn, decoration: const InputDecoration(labelText: 'BRN')),
              const SizedBox(height: 8),
              TextField(controller: _email, decoration: const InputDecoration(labelText: 'Email')),
              const SizedBox(height: 8),
              TextField(controller: _password, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
              const SizedBox(height: 8),
              TextField(controller: _confirm, decoration: const InputDecoration(labelText: 'Confirm Password'), obscureText: true),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _loading ? null : _signup,
                  child: _loading ? const CircularProgressIndicator() : const Text('Create account'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _signup() async {
    setState(() => _loading = true);
    if (_password.text != _confirm.text) {
      setState(() => _loading = false);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Passwords do not match')));
      return;
    }
    await ApiService.instance.signup(
      name: _name.text,
      email: _email.text,
      password: _password.text,
      role: UserRole.verifier,
      metadata: {
        'company': _company.text,
        'brn': _brn.text,
      },
    );
    if (!mounted) return;
    setState(() => _loading = false);
    Navigator.of(context).pushReplacementNamed('/verifier/scan');
  }
}


