import 'package:flutter/material.dart';
import 'package:credo/models/user.dart';
import 'package:credo/services/api_service.dart';
import 'package:credo/widgets/modern_card.dart';

class IssuerSignupScreen extends StatefulWidget {
  const IssuerSignupScreen({super.key});

  @override
  State<IssuerSignupScreen> createState() => _IssuerSignupScreenState();
}

class _IssuerSignupScreenState extends State<IssuerSignupScreen> {
  final TextEditingController _name = TextEditingController(text: 'Acme Institute');
  final TextEditingController _domain = TextEditingController();
  final TextEditingController _orgType = TextEditingController();
  final TextEditingController _webUrl = TextEditingController();
  final TextEditingController _brn = TextEditingController();
  final TextEditingController _address = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirm = TextEditingController();
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Issuer Signup')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ModernCard(
          title: 'Create Issuer Account',
          icon: Icons.business_outlined,
          child: Column(
            children: [
              TextField(controller: _name, decoration: const InputDecoration(labelText: 'Organization Name')),
              const SizedBox(height: 8),
              TextField(controller: _domain, decoration: const InputDecoration(labelText: 'Domain')),
              const SizedBox(height: 8),
              TextField(controller: _orgType, decoration: const InputDecoration(labelText: 'Type of Organization')),
              const SizedBox(height: 8),
              TextField(controller: _webUrl, decoration: const InputDecoration(labelText: 'Website URL')),
              const SizedBox(height: 8),
              TextField(controller: _brn, decoration: const InputDecoration(labelText: 'BRN')),
              const SizedBox(height: 8),
              TextField(controller: _address, decoration: const InputDecoration(labelText: 'Address')),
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
      role: UserRole.issuer,
      metadata: {
        'domain': _domain.text,
        'orgType': _orgType.text,
        'webUrl': _webUrl.text,
        'brn': _brn.text,
        'address': _address.text,
      },
    );
    if (!mounted) return;
    setState(() => _loading = false);
    Navigator.of(context).pushReplacementNamed('/issuer/home');
  }
}


