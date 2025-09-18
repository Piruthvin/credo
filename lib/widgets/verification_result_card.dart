import 'package:flutter/material.dart';
import 'package:credo/models/certificate.dart';

class VerificationResultCard extends StatelessWidget {
  final bool isValid;
  final Certificate? certificate;
  const VerificationResultCard({super.key, required this.isValid, required this.certificate});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(isValid ? Icons.verified : Icons.error_outline, color: isValid ? Colors.green : Colors.red),
                const SizedBox(width: 8),
                Text(
                  isValid ? 'Valid Certificate' : 'Invalid Certificate',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            if (isValid && certificate != null) ...[
              const SizedBox(height: 12),
              Text('Course: ${certificate!.courseName}'),
              Text('Issuer: ${certificate!.issuerName}'),
              Text('Learner DID: ${certificate!.learnerDid}'),
              Text('Date: ${certificate!.issuedOn.toLocal().toString().split(' ').first}'),
            ]
          ],
        ),
      ),
    );
  }
}


