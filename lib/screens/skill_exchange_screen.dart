import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';

class SkillExchangeScreen extends StatelessWidget {
  const SkillExchangeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Skill Exchange')),
      body: const Center(child: Text('Skill Exchange screen (placeholder)')),
      bottomNavigationBar: const BottomNav(),
    );
  }
}
