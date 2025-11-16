import 'package:flutter/material.dart';
import 'screens/home_input_screen.dart';

void main() {
  runApp(const StoryAIApp());
}

class StoryAIApp extends StatelessWidget {
  const StoryAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StoryAI',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomeInputScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
