import 'package:flutter/material.dart';

class CollectionScreen extends StatelessWidget {
  const CollectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ExplorerDex')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.collections, size: 80),
            SizedBox(height: 16),
            Text('Your Collection', style: TextStyle(fontSize: 24)),
            SizedBox(height: 8),
            Text('Discovered flowers, trees, rocks, landmarks, and more.'),
          ],
        ),
      ),
    );
  }
}
