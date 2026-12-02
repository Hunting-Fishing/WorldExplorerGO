import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.dashboard, size: 80),
            SizedBox(height: 16),
            Text('Welcome, Explorer!', style: TextStyle(fontSize: 24)),
            SizedBox(height: 8),
            Text('Level, XP, active quests, and recent finds will appear here.'),
          ],
        ),
      ),
    );
  }
}
