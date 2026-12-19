import 'package:flutter_test/flutter_test.dart';

import 'package:deck_of_pain/models/deck.dart';
import 'package:deck_of_pain/models/playing_card.dart';
import 'package:deck_of_pain/models/suit.dart';
import 'package:deck_of_pain/services/training_session.dart';

void main() {
  test('paquet de 54 cartes, 52 uniques plus 2 jokers', () {
    final paquet = creerPaquet();
    expect(paquet.length, 54);
    final normales = paquet.where((c) => !c.estJoker);
    expect(normales.map((c) => c.libelle).toSet().length, 52);
    expect(paquet.where((c) => c.estJoker).length, 2);
  });

  test('carte joker', () {
    const joker = PlayingCard.joker();
    expect(joker.estJoker, isTrue);
    expect(joker.reps, 0);
    expect(joker.libelle, 'JOKER');
  });

  test('repetitions par rang', () {
    expect(const PlayingCard(Suit.spades, 'A').reps, 11);
    expect(const PlayingCard(Suit.hearts, 'K').reps, 10);
    expect(const PlayingCard(Suit.clubs, '7').reps, 7);
    expect(const PlayingCard(Suit.clubs, '10').reps, 10);
  });

  test('session avec suivante, precedente, pause et fin', () {
    final s = TrainingSession()..demarrer();
    expect(s.position, 0);
    s.precedente();
    expect(s.position, 0);
    s.suivante();
    expect(s.position, 1);
    s.precedente();
    expect(s.position, 0);
    s.basculerPause();
    s.suivante();
    expect(s.position, 0);
    s.basculerPause();
    expect(s.total, 54);
    for (var i = 0; i < 54; i++) {
      s.suivante();
    }
    expect(s.termine, isTrue);
    s.dispose();
  });
}
