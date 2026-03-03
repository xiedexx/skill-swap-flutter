import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'name': 'Languages', 'icon': '🌍', 'color': Color(0xFF4F46E5)},
      {'name': 'Music', 'icon': '🎵', 'color': Color(0xFF22C55E)},
      {'name': 'Technology', 'icon': '💻', 'color': Color(0xFF06B6D4)},
      {'name': 'Arts & Crafts', 'icon': '🎨', 'color': Color(0xFFEAB308)},
    ];

    final trending = [
      {'skill': 'Spanish Language', 'learners': 234, 'type': 'exchange'},
      {'skill': 'Python Programming', 'learners': 189, 'type': 'both'},
      {'skill': 'Guitar Basics', 'learners': 156, 'type': 'paid'},
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [Color(0xFF4F46E5), Color(0xFF6366F1)]),
                  borderRadius: const BorderRadius.vertical(bottom: Radius.circular(28)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Explore Skills', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    TextField(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        hintText: 'Search any skill...',
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Categories', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 12),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      children: categories.map((c) => ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)), elevation: 2, padding: const EdgeInsets.all(12)),
                        onPressed: () => Navigator.pushNamed(context, '/skill_exchange'),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(c['icon'] as String, style: const TextStyle(fontSize: 24)), const SizedBox(height:8), Text(c['name'] as String, style: const TextStyle(fontWeight: FontWeight.w600)), const SizedBox(height:4), Text('xx teachers', style: TextStyle(color: Colors.grey[600], fontSize: 12))]),
                      )).toList(),
                    ),

                    const SizedBox(height: 16),
                    const Text('Trending Skills', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    Card(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      child: Column(
                        children: trending.map((t) => ListTile(
                          onTap: () => Navigator.pushNamed(context, '/skill_exchange'),
                          title: Text(t['skill'] as String),
                          subtitle: Text('${t['learners']} learners'),
                          trailing: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                            if ((t['type'] as String) == 'exchange') Container(padding: const EdgeInsets.symmetric(horizontal:8, vertical:4), decoration: BoxDecoration(color: Color(0xFF4F46E5).withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: const Text('Exchange', style: TextStyle(color: Color(0xFF4F46E5), fontSize: 12))),
                            if ((t['type'] as String) == 'paid') Container(padding: const EdgeInsets.symmetric(horizontal:8, vertical:4), decoration: BoxDecoration(color: Color(0xFF22C55E).withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: const Text('Paid', style: TextStyle(color: Color(0xFF22C55E), fontSize: 12))),
                          ]),
                        )).toList(),
                      ),
                    ),

                    const SizedBox(height: 16),
                    const Text('Quick Actions', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/ai-tutor'), style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)), backgroundColor: const Color(0xFF06B6D4)), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [Text('Try AI Tutor', style: TextStyle(color: Colors.white)), Icon(Icons.book, color: Colors.white)])),
                    const SizedBox(height:8),
                    OutlinedButton(onPressed: () => Navigator.pushNamed(context, '/skill_exchange'), style: OutlinedButton.styleFrom(padding: const EdgeInsets.all(14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [Text('Start Exchanging'), Icon(Icons.people)])),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: const BottomNav(),
    );
  }
}
