import 'package:flutter/material.dart';
import 'package:credo/services/api_service.dart';
import 'package:credo/models/user.dart';
import 'package:credo/widgets/modern_card.dart';

class IssuerProfileScreen extends StatelessWidget {
  const IssuerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<User?>(
      future: ApiService.instance.currentUser(),
      builder: (context, snapshot) {
        final user = snapshot.data;
        return Scaffold(
          appBar: AppBar(
            title: const Text('Issuer Profile'),
            automaticallyImplyLeading: false,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: ModernCard(
              title: 'Issuer Profile',
              icon: Icons.business_outlined,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Name: ${user?.name ?? 'Issuer'}'),
                  const SizedBox(height: 8),
                  const Row(
                    children: [
                      Icon(Icons.verified, color: Colors.green),
                      SizedBox(width: 8),
                      Text('NCVET Verified Issuer'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('DID: ${user?.did ?? 'did:example:issuer789'}'),
                  const SizedBox(height: 8),
                  Text('Wallet: ${user?.walletAddress ?? '0x1234abcd5678ef90'}'),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}


