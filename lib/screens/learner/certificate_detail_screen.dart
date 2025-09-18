import 'package:flutter/material.dart';
import 'package:credo/models/certificate.dart';
import 'package:credo/widgets/qr_code_display.dart';
import 'package:credo/widgets/certificate_viewer.dart';
import 'package:credo/services/api_service.dart';
import 'package:share_plus/share_plus.dart';

class CertificateDetailScreen extends StatelessWidget {
  const CertificateDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Certificate cert =
        ModalRoute.of(context)!.settings.arguments as Certificate;
    return Scaffold(
      appBar: AppBar(title: Text(cert.courseName)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Course: ${cert.courseName}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text('Issuer: ${cert.issuerName}'),
            Text('Learner: ${cert.learnerName}'),
            Text(
              'Date: ${cert.issuedOn.toLocal().toString().split(' ').first}',
            ),
            const SizedBox(height: 16),
            const Text('Certificate QR (TxID/ID):'),
            const SizedBox(height: 8),
            QRCodeDisplay(data: cert.transactionId),
            const SizedBox(height: 16),
            Text('Certificate ID: ${cert.id}'),
            Text('File Hash: ${cert.fileHash}'),
            const SizedBox(height: 16),
            CertificateViewer(certificateId: cert.id),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                ElevatedButton.icon(
                  onPressed: () async {
                    final ok = await ApiService.instance.pushToSkillIndia(
                      cert.id,
                    );
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          ok ? 'Sent to Skill India (mock)' : 'Failed (mock)',
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.send),
                  label: const Text('Send to Skill India'),
                ),
                ElevatedButton.icon(
                  onPressed: () async {
                    final ok = await ApiService.instance.pushToABC(cert.id);
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          ok ? 'Pushed to ABC (mock)' : 'Failed (mock)',
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.account_balance),
                  label: const Text('Push to ABC'),
                ),
                ElevatedButton.icon(
                  onPressed: () async {
                    final link = await ApiService.instance
                        .generateShareableLink(cert.id);
                    await Share.share(link, subject: 'Share Certificate');
                  },
                  icon: const Icon(Icons.ios_share),
                  label: const Text('Share'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
