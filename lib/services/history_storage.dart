import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/workout.dart';

// Historique des entrainements, stocke en JSON dans shared_preferences
class HistoryStorage {
  static const _cle = 'dop-historique';

  // Liste du plus recent au plus ancien
  static Future<List<Workout>> charger() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final brut = prefs.getString(_cle);
      if (brut == null) return [];
      final liste = (jsonDecode(brut) as List)
          .map((e) => Workout.fromJson(e as Map<String, dynamic>))
          .toList();
      liste.sort((a, b) => b.date.compareTo(a.date));
      return liste;
    } catch (_) {
      // donnees illisibles ou stockage indisponible
      return [];
    }
  }

  // Ajoute un entrainement et indique s'il bat le record
  static Future<bool> ajouter(Workout workout) async {
    final liste = await charger();
    final record = liste.isEmpty ||
        workout.secondes < liste.map((w) => w.secondes).reduce((a, b) => a < b ? a : b);
    liste.insert(0, workout);
    await _ecrire(liste);
    return record;
  }

  static Future<void> effacer() => _ecrire([]);

  static Future<void> _ecrire(List<Workout> liste) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_cle, jsonEncode(liste.map((w) => w.toJson()).toList()));
    } catch (_) {
      // stockage indisponible, l'historique n'est pas sauvegarde
    }
  }
}
