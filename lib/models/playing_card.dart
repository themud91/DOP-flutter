import 'suit.dart';

// Une carte, composee d'un palo et d'un rang, ou un joker sans palo
class PlayingCard {
  const PlayingCard(Suit this.suit, this.rang);

  const PlayingCard.joker()
      : suit = null,
        rang = 'JOKER';

  final Suit? suit;
  final String rang;

  bool get estJoker => suit == null;

  // Repetitions, As = 11, figures = 10, le reste = sa valeur, joker = 0
  int get reps {
    if (estJoker) return 0;
    if (rang == 'A') return 11;
    return int.tryParse(rang) ?? 10;
  }

  String get libelle => estJoker ? 'JOKER' : '$rang of ${suit!.nom}';
}
