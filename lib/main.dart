import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/action_screen.dart';
import 'screens/result_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/skill_exchange_screen.dart';
import 'screens/paid_lesson_screen.dart';
import 'screens/ai_tutor_screen.dart';
import 'screens/login_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Figma → Flutter',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/action': (context) => const ActionScreen(),
        '/result': (context) => const ResultScreen(),
        '/explore': (context) => const ExploreScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/skill_exchange': (context) => const SkillExchangeScreen(),
        '/paid-lesson': (context) => const PaidLessonScreen(),
        '/ai-tutor': (context) => const AITutorScreen(),
        '/login': (context) => const LoginScreen(),
      },
    );
  }
}
