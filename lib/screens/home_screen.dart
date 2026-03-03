import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  Widget _buildCard(BuildContext context, IconData icon, String title, String subtitle, Color start, Color end, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [start, end], begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0,4))],
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 13)),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 16)
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 18),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0,2))],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Hello, Alex 👋', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                          SizedBox(height:6),
                          Text('What would you like to learn today?', style: TextStyle(color: Colors.black54)),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: const [
                        CircleAvatar(radius: 22, backgroundColor: Color(0xFF4F46E5), child: Text('A', style: TextStyle(color: Colors.white))),
                        SizedBox(height:8),
                        Text('1250 pts', style: TextStyle(color: Colors.black54, fontSize: 12))
                      ],
                    )
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Search
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: TextField(
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: 'Search skills or teachers...',
                    filled: true,
                    fillColor: Colors.grey[100],
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Cards
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    _buildCard(context, Icons.repeat_rounded, 'Exchange Skills', 'Trade knowledge with peers. Learn guitar, teach coding!', const Color(0xFF4F46E5), const Color(0xFF6366F1), () => Navigator.pushNamed(context, '/skill_exchange')),
                    const SizedBox(height: 12),
                    _buildCard(context, Icons.school, 'Find a Teacher', 'Book professional lessons with verified experts', const Color(0xFF22C55E), const Color(0xFF16A34A), () => Navigator.pushNamed(context, '/paid-lesson')),
                    const SizedBox(height: 12),
                    _buildCard(context, Icons.smart_toy, 'AI Tutor', 'Learn anything, anytime with your AI assistant', const Color(0xFF06B6D4), const Color(0xFF0891B2), () => Navigator.pushNamed(context, '/ai-tutor')),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // Recommended (sample list)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Recommended for You', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                        TextButton(onPressed: () {}, child: const Text('See all'))
                      ],
                    ),
                    const SizedBox(height: 8),
                    Column(
                      children: List.generate(3, (index) => Card(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        child: ListTile(
                          onTap: () => Navigator.pushNamed(context, '/skill_exchange'),
                          leading: CircleAvatar(backgroundImage: NetworkImage('https://picsum.photos/seed/$index/200')),
                          title: Text(index==0? 'Sarah Chen':'Alex Morgan'),
                          subtitle: Text(index==0? 'Japanese Language':'Guitar & Music'),
                          trailing: ElevatedButton(onPressed: () {}, child: Text(index==0? 'Connect':'Book')),
                        ),
                      )),
                    )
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
