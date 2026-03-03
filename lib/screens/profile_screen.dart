import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final stats = [
      {'label': 'Exchanges', 'value': '12'},
      {'label': 'Lessons', 'value': '8'},
      {'label': 'Rating', 'value': '4.9'},
    ];

    final skillsOffering = ['Web Development', 'React', 'UI/UX Design'];
    final skillsLearning = ['Spanish', 'Guitar', 'Photography'];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [Color(0xFF4F46E5), Color(0xFF6366F1)]),
                  borderRadius: const BorderRadius.vertical(bottom: Radius.circular(28)),
                ),
                child: Column(
                  children: const [
                    Align(alignment: Alignment.topRight, child: CircleAvatar(radius: 18, backgroundColor: Colors.white24, child: Icon(Icons.settings, color: Colors.white))),
                    SizedBox(height: 8),
                    CircleAvatar(radius: 44, backgroundColor: Colors.white, child: Text('AJ', style: TextStyle(color: Color(0xFF4F46E5), fontSize: 28))),
                    SizedBox(height: 12),
                    Text('Alex Johnson', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(height: 6),
                    Text('alex.johnson@email.com', style: TextStyle(color: Colors.white70)),
                  ],
                ),
              ),

              // Stats card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Container(
                  transform: Matrix4.translationValues(0.0, -36.0, 0.0),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)]),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: stats.map((s) => Column(children: [Text(s['value']!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), const SizedBox(height:6), Text(s['label']!, style: TextStyle(color: Colors.black54))])).toList(),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // Points & history
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(color: Colors.amber[50], borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.amber[100]!)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Row(children: const [Icon(Icons.monetization_on, color: Colors.amber), SizedBox(width:8), Text('SkillSwap Points', style: TextStyle(fontWeight: FontWeight.bold))]), Text('1250', style: const TextStyle(fontWeight: FontWeight.bold))]),
                          const SizedBox(height: 8),
                          const Text('Earn points by teaching skills and spend them to learn from others', style: TextStyle(color: Colors.black54)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Skills
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)]),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [Text('My Skills', style: TextStyle(fontWeight: FontWeight.bold)), Text('Edit', style: TextStyle(color: Color(0xFF4F46E5)))]),
                        const SizedBox(height: 8),
                        const Text('Teaching', style: TextStyle(color: Colors.green)),
                        const SizedBox(height: 8),
                        Wrap(spacing: 8, children: skillsOffering.map((s) => Chip(label: Text(s))).toList()),
                        const SizedBox(height: 12),
                        const Text('Learning', style: TextStyle(color: Colors.blue)),
                        const SizedBox(height: 8),
                        Wrap(spacing: 8, children: skillsLearning.map((s) => Chip(label: Text(s))).toList()),
                      ]),
                    ),
                    const SizedBox(height: 12),

                    // Menu
                    Container(
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)]),
                      child: Column(children: [
                        ListTile(leading: const CircleAvatar(backgroundColor: Colors.grey, child: Icon(Icons.edit)), title: const Text('Edit Profile'), trailing: const Icon(Icons.chevron_right)),
                        ListTile(leading: const CircleAvatar(backgroundColor: Colors.grey, child: Icon(Icons.repeat)), title: const Text('My Exchanges'), trailing: const Icon(Icons.chevron_right)),
                        ListTile(leading: const CircleAvatar(backgroundColor: Colors.grey, child: Icon(Icons.school)), title: const Text('My Lessons'), trailing: const Icon(Icons.chevron_right)),
                      ]),
                    ),

                    const SizedBox(height: 12),
                    ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/login'), style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.red, elevation: 2, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))), child: const Padding(padding: EdgeInsets.symmetric(vertical:14.0), child: Text('Log Out'))),
                  ],
                ),
              ),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const BottomNav(),
    );
  }
}
