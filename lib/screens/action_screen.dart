import 'package:flutter/material.dart';

class ActionScreen extends StatelessWidget {
  const ActionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Action')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Действие', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 12),
            const TextField(decoration: InputDecoration(labelText: 'Введите текст')),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/result'),
              child: const Text('Завершить'),
            ),
          ],
        ),
      ),
    );
  }
}
