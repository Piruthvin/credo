import 'package:flutter/material.dart';
import 'package:credo/screens/verifier/verify_by_id_screen.dart';
import 'package:credo/screens/verifier/verify_by_hash_screen.dart';
import 'package:credo/screens/verifier/qr_scanner_screen.dart';

class VerifierHomeScreen extends StatefulWidget {
  const VerifierHomeScreen({super.key});

  @override
  State<VerifierHomeScreen> createState() => _VerifierHomeScreenState();
}

class _VerifierHomeScreenState extends State<VerifierHomeScreen> {
  int _index = 0;
  @override
  Widget build(BuildContext context) {
    final pages = const [VerifyByIdScreen(), VerifyByHashScreen(), QRScannerScreen()];
    return Scaffold(
      appBar: AppBar(title: const Text('Verifier')),
      body: pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.numbers), label: 'By ID'),
          BottomNavigationBarItem(icon: Icon(Icons.tag), label: 'By Hash'),
          BottomNavigationBarItem(icon: Icon(Icons.qr_code_scanner), label: 'QR Scan'),
        ],
      ),
    );
  }
}


