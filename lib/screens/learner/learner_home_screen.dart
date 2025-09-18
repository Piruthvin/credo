import 'package:flutter/material.dart';
import 'package:credo/screens/learner/dashboard_screen.dart';
import 'package:credo/screens/learner/profile_screen.dart';

class LearnerHomeScreen extends StatefulWidget {
  const LearnerHomeScreen({super.key});

  @override
  State<LearnerHomeScreen> createState() => _LearnerHomeScreenState();
}

class _LearnerHomeScreenState extends State<LearnerHomeScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = const [LearnerDashboardScreen(), LearnerProfileScreen()];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Learner'),
        automaticallyImplyLeading: false,
      ),
      body: pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.wallet), label: 'Wallet'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}


