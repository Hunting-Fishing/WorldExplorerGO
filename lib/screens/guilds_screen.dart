import 'package:flutter/material.dart';

class GuildsScreen extends StatelessWidget {
  const GuildsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Guilds')),
      body: const Center(
        child: Text('Join or create guilds'),
      ),
    );
  }
}
