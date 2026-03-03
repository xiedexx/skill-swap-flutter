import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';

class PaidLessonScreen extends StatelessWidget {
  const PaidLessonScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Paid Lesson')),
      body: const Center(child: Text('Paid Lesson screen (placeholder)')),
      bottomNavigationBar: const BottomNav(),
    );
  }
}
