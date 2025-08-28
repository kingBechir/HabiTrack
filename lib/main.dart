import 'package:flutter/material.dart';
import 'home_page.dart'; // j'importe ma page d'accueil

void main() {
  runApp(HabiTrack()); // je lance mon app
}

// widget principal de l'app
class HabiTrack extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // j'enlève le bandeau debug
      title: 'HabiTrack', // nom de l'app
      theme: ThemeData(
        primarySwatch: Colors.purple, // je mets violet comme couleur principale
      ),
      home: HomePage(), // la page de démarrage sera HomePage
    );
  }
}
