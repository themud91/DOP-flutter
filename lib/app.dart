import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'theme.dart';

// Racine de l'application, avec theme sombre et ecran principal
class DeckOfPainApp extends StatelessWidget {
  const DeckOfPainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'The Deck of Pain',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const HomeScreen(),
    );
  }
}
