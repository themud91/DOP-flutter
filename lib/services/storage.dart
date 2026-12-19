import 'package:shared_preferences/shared_preferences.dart';

import '../models/suit.dart';

// Stockage local des exercices par palo et de la penalite des jokers
class Storage {
  static const _prefixe = 'dop-exercice-';
  static const _clePenalite = 'dop-penalite';
  static const penaliteDefaut = 'Plank 1 min';

  static Future<String> chargerPenalite() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final valeur = prefs.getString(_clePenalite);
      if (valeur != null && valeur.isNotEmpty) return valeur;
    } catch (_) {
      // stockage indisponible, on garde la valeur par defaut
    }
    return penaliteDefaut;
  }

  static Future<void> sauvegarderPenalite(String penalite) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_clePenalite, penalite);
    } catch (_) {
      // stockage indisponible, on garde la valeur en memoire
    }
  }

  // Lit les exercices sauvegardes, valeurs par defaut sinon
  static Future<Map<Suit, String>> charger() async {
    final resultat = {for (final s in Suit.values) s: s.exerciceDefaut};
    try {
      final prefs = await SharedPreferences.getInstance();
      for (final suit in Suit.values) {
        final valeur = prefs.getString('$_prefixe${suit.name}');
        if (valeur != null && valeur.isNotEmpty) resultat[suit] = valeur;
      }
    } catch (_) {
      // stockage indisponible, on garde les valeurs par defaut
    }
    return resultat;
  }

  static Future<void> sauvegarder(Map<Suit, String> exercices) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      for (final entree in exercices.entries) {
        await prefs.setString('$_prefixe${entree.key.name}', entree.value);
      }
    } catch (_) {
      // stockage indisponible, on garde les valeurs en memoire
    }
  }
}
