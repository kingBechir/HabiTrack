import 'package:flutter/material.dart';
import 'home_page.dart';

// entrée de l’app
void main() {
  // je lance l’application Flutter
  runApp(const HabiTrackApp());
}

// MaterialApp de base
class HabiTrackApp extends StatelessWidget {
  const HabiTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    // thème simple avec du violet
    return MaterialApp(
      debugShowCheckedModeBanner: false, // j’enlève le banner
      title: 'HabiTrack',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true, // nouveau style
      ),
      home: const HomePage(), // écran d’accueil
    );
  }
}
