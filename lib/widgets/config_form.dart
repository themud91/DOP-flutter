import 'dart:async';

import 'package:flutter/material.dart';

import '../models/deck.dart';
import '../models/suit.dart';
import '../services/storage.dart';
import '../theme.dart';
import 'app_button.dart';
import 'suit_icon.dart';

// Formulaire avec un exercice par palo, la penalite des jokers et un bouton Save
class ConfigForm extends StatefulWidget {
  const ConfigForm({
    super.key,
    required this.exercices,
    required this.penalite,
    required this.onSave,
  });

  final Map<Suit, String> exercices;
  final String penalite;
  final void Function(Map<Suit, String> exercices, String penalite) onSave;

  @override
  State<ConfigForm> createState() => _ConfigFormState();
}

class _ConfigFormState extends State<ConfigForm> {
  late final Map<Suit, TextEditingController> _champs;
  late final TextEditingController _champPenalite;
  String _message = '';
  Timer? _effaceur;

  @override
  void initState() {
    super.initState();
    _champs = {
      for (final s in Suit.values)
        s: TextEditingController(text: widget.exercices[s]),
    };
    _champPenalite = TextEditingController(text: widget.penalite);
  }

  @override
  void dispose() {
    _effaceur?.cancel();
    for (final c in _champs.values) {
      c.dispose();
    }
    _champPenalite.dispose();
    super.dispose();
  }

  void _guardar() {
    FocusScope.of(context).unfocus();
    final resultat = <Suit, String>{};
    for (final s in Suit.values) {
      final valeur = _champs[s]!.text.trim();
      resultat[s] = valeur.isEmpty ? s.exerciceDefaut : valeur;
      _champs[s]!.text = resultat[s]!;
    }
    final penalite = _champPenalite.text.trim().isEmpty
        ? Storage.penaliteDefaut
        : _champPenalite.text.trim();
    _champPenalite.text = penalite;
    widget.onSave(resultat, penalite);
    setState(() => _message = 'Saved');
    _effaceur?.cancel();
    _effaceur = Timer(const Duration(seconds: 2), () {
      if (mounted) setState(() => _message = '');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Exercises',
          style: TextStyle(
            fontFamily: fontTitre,
            fontVariations: poidsGras,
            fontSize: 16,
            color: AppColors.muted,
          ),
        ),
        const SizedBox(height: 12),
        for (final suit in Suit.values)
          _ligne(
            icone: SuitIcon(suit: suit),
            nom: suit.nom,
            champ: _champs[suit]!,
            indice: suit.exerciceDefaut,
          ),
        _ligne(
          icone: const Icon(Icons.star, size: 20, color: AppColors.accent),
          nom: 'Joker x$nombreJokers',
          champ: _champPenalite,
          indice: Storage.penaliteDefaut,
        ),
        const SizedBox(height: 2),
        AppButton(label: 'Save', onPressed: _guardar),
        Container(
          height: 32,
          alignment: Alignment.center,
          child: Text(_message, style: const TextStyle(color: AppColors.accent)),
        ),
      ],
    );
  }

  // Ligne du formulaire avec icone, nom et champ texte
  Widget _ligne({
    required Widget icone,
    required String nom,
    required TextEditingController champ,
    required String indice,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          SizedBox(width: 24, child: icone),
          const SizedBox(width: 8),
          SizedBox(width: 96, child: Text(nom)),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: champ,
              style: const TextStyle(fontSize: 17),
              decoration: InputDecoration(
                hintText: indice,
                hintStyle: const TextStyle(color: AppColors.muted),
                isDense: true,
                filled: true,
                fillColor: AppColors.surface,
                contentPadding: const EdgeInsets.all(10),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: const BorderSide(color: AppColors.accent),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
