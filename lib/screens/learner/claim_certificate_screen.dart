import 'package:flutter/material.dart';
import 'package:credo/services/api_service.dart';

class ClaimCertificateScreen extends StatefulWidget {
  const ClaimCertificateScreen({super.key});

  @override
  State<ClaimCertificateScreen> createState() => _ClaimCertificateScreenState();
}

class _ClaimCertificateScreenState extends State<ClaimCertificateScreen> {
  final TextEditingController _certId = TextEditingController(text: 'CERT-1002');
  bool _loading = false;
  String? _message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Claim Certificate')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Enter Certificate ID to claim:'),
            const SizedBox(height: 8),
            TextField(
              controller: _certId,
              decoration: const InputDecoration(border: OutlineInputBorder(), labelText: 'Certificate ID'),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _loading ? null : _claim,
                child: _loading ? const CircularProgressIndicator() : const Text('Claim'),
              ),
            ),
            if (_message != null) ...[
              const SizedBox(height: 16),
              Text(_message!),
            ]
          ],
        ),
      ),
    );
  }

  Future<void> _claim() async {
    setState(() {
      _loading = true;
      _message = null;
    });
    final result = await ApiService.instance.claimCertificate(_certId.text);
    setState(() {
      _loading = false;
      _message = result != null ? 'Claimed successfully.' : 'Certificate not found.';
    });
  }
}


