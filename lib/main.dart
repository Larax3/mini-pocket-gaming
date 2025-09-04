import 'package:flutter/material.dart';
import 'screens/homescreen.dart';
import 'screens/tttscreen.dart';
import 'screens/memoryscreen.dart';
import 'screens/snakescreen.dart';
import 'screens/rpsscreen.dart';
import 'screens/settingsscreen.dart';
import 'screens/resultscreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Pocket Gaming',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/ticTacToe': (context) => const TTTScreen(),
        '/memoryGame': (context) => const MemoryScreen(),
        '/snakeGame': (context) => const SnakeScreen(),
        '/rockPaperScissors': (context) => const RPSScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/results': (context) => const ResultScreen(),
      },
    );
  }
}
