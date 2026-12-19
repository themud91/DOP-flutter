import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/deck.dart';
import '../models/playing_card.dart';
import '../models/workout.dart';

// Etat d'un entrainement, avec paquet, position, chronometre et pause
class TrainingSession extends ChangeNotifier {
  List<PlayingCard> _paquet = [];
  int _position = 0;
  bool _termine = false;
  bool _enPause = false;
  final Stopwatch _chrono = Stopwatch();
  Timer? _minuterie;

  // Appele a la fin du paquet avec la duree en secondes
  void Function(int secondes)? onTermine;

  bool get actif => _paquet.isNotEmpty && !_termine;
  bool get demarre => _paquet.isNotEmpty;
  bool get termine => _termine;
  bool get enPause => _enPause;
  int get position => _position;
  int get total => _paquet.length;
  bool get estPremiere => _position == 0;
  PlayingCard? get carte => actif ? _paquet[_position] : null;

  int get secondes => _chrono.elapsed.inSeconds;
  String get temps => formaterDuree(secondes);

  void demarrer() {
    _paquet = creerPaquet();
    _position = 0;
    _termine = false;
    _enPause = false;
    _chrono
      ..reset()
      ..start();
    _minuterie?.cancel();
    _minuterie = Timer.periodic(const Duration(seconds: 1), (_) => notifyListeners());
    notifyListeners();
  }

  void suivante() {
    if (!actif || _enPause) return;
    if (_position + 1 < _paquet.length) {
      _position++;
    } else {
      _terminer();
    }
    notifyListeners();
  }

  void precedente() {
    if (!actif || _enPause || estPremiere) return;
    _position--;
    notifyListeners();
  }

  void basculerPause() {
    if (!actif) return;
    _enPause = !_enPause;
    if (_enPause) {
      _chrono.stop();
    } else {
      _chrono.start();
    }
    notifyListeners();
  }

  void _terminer() {
    _termine = true;
    _enPause = false;
    _chrono.stop();
    _minuterie?.cancel();
    _minuterie = null;
    onTermine?.call(secondes);
  }

  @override
  void dispose() {
    _minuterie?.cancel();
    super.dispose();
  }
}
