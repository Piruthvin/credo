import 'package:flutter/material.dart';
import 'package:credo/screens/issuer/dashboard_screen.dart';
import 'package:credo/screens/issuer/template_management_screen.dart';
import 'package:credo/screens/issuer/profile_screen.dart';

class IssuerHomeScreen extends StatefulWidget {
  const IssuerHomeScreen({super.key});

  @override
  State<IssuerHomeScreen> createState() => _IssuerHomeScreenState();
}

class _IssuerHomeScreenState extends State<IssuerHomeScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = const [IssuerDashboardScreen(), TemplateManagementScreen(), IssuerProfileScreen()];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Issuer'),
        automaticallyImplyLeading: false,
      ),
      body: pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.description), label: 'Templates'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
