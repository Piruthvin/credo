import 'package:flutter/material.dart';
import 'package:credo/models/certificate.dart';
import 'package:credo/services/api_service.dart';
import 'package:credo/widgets/certificate_card.dart';

class LearnerDashboardScreen extends StatefulWidget {
  const LearnerDashboardScreen({super.key});

  @override
  State<LearnerDashboardScreen> createState() => _LearnerDashboardScreenState();
}

class _LearnerDashboardScreenState extends State<LearnerDashboardScreen> {
  late Future<List<Certificate>> _future;

  @override
  void initState() {
    super.initState();
    _future = ApiService.instance.getLearnerCertificates('did:example:learner123');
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
                        Icons.school_outlined,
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
                            'My Certificates',
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Manage your digital credentials',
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
                                'No certificates yet',
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  color: Colors.grey[600],
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Your certificates will appear here',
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
                            child: CertificateCard(
                              certificate: c,
                              onTap: () {
                                Navigator.of(context).pushNamed('/learner/certificate', arguments: c);
                              },
                            ),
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
            heroTag: 'claim',
            onPressed: () => Navigator.of(context).pushNamed('/learner/claim'),
            icon: const Icon(Icons.download_done),
            label: const Text('Claim'),
            backgroundColor: const Color(0xFF1F7A8C),
          ),
          const SizedBox(height: 8),
          FloatingActionButton.extended(
            heroTag: 'digilocker',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Link to Digilocker (mock)')),
              );
            },
            icon: const Icon(Icons.cloud_upload),
            label: const Text('Digilocker'),
            backgroundColor: const Color(0xFF2E7D32),
          ),
          const SizedBox(height: 8),
          FloatingActionButton.extended(
            heroTag: 'skill-india',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Link to Skill India (mock)')),
              );
            },
            icon: const Icon(Icons.domain_verification),
            label: const Text('Skill India'),
            backgroundColor: const Color(0xFF1976D2),
          ),
        ],
      ),
    );
  }
}


