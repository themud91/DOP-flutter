import 'package:flutter/material.dart';

import '../models/suit.dart';
import '../services/training_session.dart';
import '../theme.dart';
import 'suit_icon.dart';

// Carte affichee avec nom du rang et du palo, exercice et repetitions
class CardView extends StatelessWidget {
  const CardView({
    super.key,
    required this.session,
    required this.exercices,
    required this.penalite,
    this.record = false,
  });

  final TrainingSession session;
  final Map<Suit, String> exercices;
  final String penalite;
  final bool record;

  @override
  Widget build(BuildContext context) {
    final carte = session.carte;
    final suit = carte?.suit;
    final titre = carte?.libelle ?? 'Deck complete';
    final String detail;
    if (carte == null) {
      detail = 'Time ${session.temps}';
    } else if (carte.estJoker) {
      detail = penalite;
    } else {
      detail = '${exercices[suit]} x ${carte.reps}';
    }

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 24, bottom: 16),
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (suit != null) ...[
                SuitIcon(suit: suit, size: 32),
                const SizedBox(width: 10),
              ],
              if (carte != null && carte.estJoker) ...[
                const Icon(Icons.star, size: 32, color: AppColors.accent),
                const SizedBox(width: 10),
              ],
              Flexible(
                child: Text(
                  titre,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontFamily: fontTitre, fontSize: 24),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            detail,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.accent, fontSize: 29),
          ),
          if (carte == null && record) ...[
            const SizedBox(height: 8),
            const Text(
              'New best!',
              style: TextStyle(
                fontFamily: fontTitre,
                fontVariations: poidsGras,
                fontSize: 18,
                color: AppColors.accent,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
