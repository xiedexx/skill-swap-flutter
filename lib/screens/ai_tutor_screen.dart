import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';

class AITutorScreen extends StatelessWidget {
  const AITutorScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Tutor')),
      body: const Center(child: Text('AI Tutor screen (placeholder)')),
      bottomNavigationBar: const BottomNav(),
    );
  }
}
