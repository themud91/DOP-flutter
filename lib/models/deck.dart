import 'dart:math';

import 'playing_card.dart';
import 'suit.dart';

const List<String> rangs = [
  'A', '2', '3', '4', '5', '6', '7', '8', '9', '10', 'J', 'Q', 'K',
];

const int nombreJokers = 2;

// Cree un paquet de 54 cartes, 52 plus 2 jokers, melange (Fisher-Yates)
List<PlayingCard> creerPaquet([Random? random]) {
  final alea = random ?? Random();
  final cartes = <PlayingCard>[
    for (final suit in Suit.values)
      for (final rang in rangs) PlayingCard(suit, rang),
    for (var i = 0; i < nombreJokers; i++) const PlayingCard.joker(),
  ];
  for (var i = cartes.length - 1; i > 0; i--) {
    final j = alea.nextInt(i + 1);
    final temp = cartes[i];
    cartes[i] = cartes[j];
    cartes[j] = temp;
  }
  return cartes;
}
