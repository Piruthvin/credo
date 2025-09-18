import 'package:flutter/material.dart';
import 'package:credo/services/api_service.dart';
import 'package:credo/widgets/verification_result_card.dart';

class VerifyByIdScreen extends StatefulWidget {
  const VerifyByIdScreen({super.key});

  @override
  State<VerifyByIdScreen> createState() => _VerifyByIdScreenState();
}

class _VerifyByIdScreenState extends State<VerifyByIdScreen> {
  final TextEditingController _id = TextEditingController();
  bool _loading = false;
  (bool, dynamic)? _result; // (isValid, Certificate?)

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Verify by Certificate ID'),
          const SizedBox(height: 8),
          TextField(
            controller: _id,
            decoration: const InputDecoration(labelText: 'Certificate ID', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _loading ? null : _verify,
              child: _loading ? const CircularProgressIndicator() : const Text('Verify'),
            ),
          ),
          const SizedBox(height: 12),
          if (_result != null)
            VerificationResultCard(isValid: _result!.$1, certificate: _result!.$2),
        ],
      ),
    );
  }

  Future<void> _verify() async {
    setState(() {
      _loading = true;
      _result = null;
    });
    final res = await ApiService.instance.verifyById(_id.text.trim());
    setState(() {
      _loading = false;
      _result = res;
    });
  }
}


