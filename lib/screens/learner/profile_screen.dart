import 'package:flutter/material.dart';
import 'package:credo/services/api_service.dart';
import 'package:credo/models/user.dart';
import 'package:credo/widgets/modern_card.dart';

class LearnerProfileScreen extends StatefulWidget {
  const LearnerProfileScreen({super.key});

  @override
  State<LearnerProfileScreen> createState() => _LearnerProfileScreenState();
}

class _LearnerProfileScreenState extends State<LearnerProfileScreen> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _aadhaar = TextEditingController();
  User? _user;
  bool _loading = true;
  bool _aadhaarVerified = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final u = await ApiService.instance.currentUser();
    setState(() {
      _user = u;
      _name.text = u?.name ?? 'Learner';
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        automaticallyImplyLeading: false,
      ),
    body: _loading
      ? const Center(child: CircularProgressIndicator())
      : Padding(
              padding: const EdgeInsets.all(16.0),
              child: ModernCard(
                title: 'Profile',
                icon: Icons.person_outline,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: _name,
                      decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder()),
                    ),
                    const SizedBox(height: 12),
                    Text('DID: ${_user?.did ?? 'did:example:learner123'}'),
                    const SizedBox(height: 8),
                    Text('Wallet: ${_user?.walletAddress ?? '0x1234abcd5678ef90'}'),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _aadhaar,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Aadhaar Number', border: OutlineInputBorder()),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: () async {
                            final ok = await ApiService.instance.linkAadhaar(_aadhaar.text);
                            if (!mounted) return;
                            setState(() => _aadhaarVerified = ok);
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ok ? 'Aadhaar verified via Digilocker (mock)' : 'Verification failed (mock)')));
                          },
                          child: const Text('Verify via Digilocker'),
                        ),
                        const SizedBox(width: 12),
                        if (_aadhaarVerified) const Icon(Icons.verified, color: Colors.green),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile saved (mock)')));
                        },
                        child: const Text('Save'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}


