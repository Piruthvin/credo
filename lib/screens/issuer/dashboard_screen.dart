import 'package:flutter/material.dart';
import 'package:credo/models/certificate.dart';
import 'package:credo/services/api_service.dart';
import 'package:credo/widgets/certificate_card.dart';

class IssuerDashboardScreen extends StatefulWidget {
  const IssuerDashboardScreen({super.key});

  @override
  State<IssuerDashboardScreen> createState() => _IssuerDashboardScreenState();
}

class _IssuerDashboardScreenState extends State<IssuerDashboardScreen> {
  late Future<List<Certificate>> _future;

  @override
  void initState() {
    super.initState();
    _future = ApiService.instance.getIssuerCertificates('Acme Institute');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1F7A8C),
              Color(0xFFBFDBF7),
            ],
            stops: [0.0, 0.3],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.business_outlined,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Issued Certificates',
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Manage your certificate issuance',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                  ),
                  child: FutureBuilder<List<Certificate>>(
                    future: _future,
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }
                      final List<Certificate> certs = snapshot.data!;
                      if (certs.isEmpty) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.verified_user_outlined,
                                size: 64,
                                color: Colors.grey[400],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'No certificates issued yet',
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  color: Colors.grey[600],
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Start issuing certificates to learners',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        );
                      }
                      return ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: certs.length,
                        itemBuilder: (context, index) {
                          final c = certs[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: CertificateCard(certificate: c),
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton.extended(
            heroTag: 'single-issue',
            onPressed: () => Navigator.of(context).pushNamed('/issuer/issue'),
            icon: const Icon(Icons.add),
            label: const Text('Issue'),
            backgroundColor: const Color(0xFF1F7A8C),
          ),
          const SizedBox(height: 8),
          FloatingActionButton.extended(
            heroTag: 'bulk-issue',
            onPressed: () => Navigator.of(context).pushNamed('/issuer/bulk-issue'),
            icon: const Icon(Icons.upload_file),
            label: const Text('Bulk'),
            backgroundColor: const Color(0xFF2E7D32),
          ),
          const SizedBox(height: 8),
          FloatingActionButton.extended(
            heroTag: 'template',
            onPressed: () => Navigator.of(context).pushNamed('/issuer/template'),
            icon: const Icon(Icons.description),
            label: const Text('Template'),
            backgroundColor: const Color(0xFF1976D2),
          ),
        ],
      ),
    );
  }
}


