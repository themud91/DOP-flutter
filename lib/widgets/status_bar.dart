import 'package:flutter/material.dart';

import '../services/training_session.dart';
import '../theme.dart';

// Compteur de cartes a gauche, chronometre a droite
class StatusBar extends StatelessWidget {
  const StatusBar({super.key, required this.session});

  final TrainingSession session;

  @override
  Widget build(BuildContext context) {
    final compteur = session.termine ? session.total : session.position + 1;
    const style = TextStyle(color: AppColors.muted, fontSize: 17);
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Card $compteur/${session.total}', style: style),
          Text(session.enPause ? 'PAUSED ${session.temps}' : session.temps, style: style),
        ],
      ),
    );
  }
}
