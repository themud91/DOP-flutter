import 'dart:async';

import 'package:flutter/material.dart';

import '../models/suit.dart';
import '../models/workout.dart';
import '../services/history_storage.dart';
import '../services/storage.dart';
import '../services/training_session.dart';
import '../theme.dart';
import '../widgets/app_button.dart';
import '../widgets/card_view.dart';
import '../widgets/config_form.dart';
import '../widgets/status_bar.dart';
import 'history_screen.dart';

// Ecran unique avec logo, titre, configuration, entrainement et pied de page
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TrainingSession _session = TrainingSession();
  Map<Suit, String>? _exercices;
  String _penalite = Storage.penaliteDefaut;
  bool _record = false;

  @override
  void initState() {
    super.initState();
    _session.onTermine = _enregistrer;
    _chargerConfig();
  }

  Future<void> _chargerConfig() async {
    final exercices = await Storage.charger();
    final penalite = await Storage.chargerPenalite();
    if (!mounted) return;
    setState(() {
      _penalite = penalite;
      _exercices = exercices;
    });
  }

  @override
  void dispose() {
    _session.dispose();
    super.dispose();
  }

  void _sauvegarder(Map<Suit, String> valeurs, String penalite) {
    setState(() {
      _exercices = valeurs;
      _penalite = penalite;
    });
    Storage.sauvegarder(valeurs);
    Storage.sauvegarderPenalite(penalite);
  }

  // Sauvegarde le paquet termine dans l'historique
  Future<void> _enregistrer(int secondes) async {
    final record = await HistoryStorage.ajouter(
      Workout(date: DateTime.now(), secondes: secondes),
    );
    if (mounted) setState(() => _record = record);
  }

  void _ouvrirHistorique() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const HistoryScreen()),
    );
  }

  Future<void> _melanger() async {
    if (_session.actif) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: AppColors.surface,
          content: const Text('Restart training?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Restart'),
            ),
          ],
        ),
      );
      if (ok != true) return;
    }
    setState(() => _record = false);
    _session.demarrer();
  }

  @override
  Widget build(BuildContext context) {
    final exercices = _exercices;
    return Scaffold(
      body: SafeArea(
        child: exercices == null
            ? const SizedBox.shrink()
            : Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          const _ClignotantLogo(),
                          const Spacer(),
                          IconButton(
                            icon: const Icon(Icons.history),
                            color: AppColors.accent,
                            tooltip: 'History',
                            onPressed: _ouvrirHistorique,
                          ),
                        ],
                      ),
                      const _Titre(),
                      ConfigForm(
                        exercices: exercices,
                        penalite: _penalite,
                        onSave: _sauvegarder,
                      ),
                      const SizedBox(height: 16),
                      _entrainement(exercices),
                      const _PiedDePage(),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  Widget _entrainement(Map<Suit, String> exercices) {
    return ListenableBuilder(
      listenable: _session,
      builder: (context, _) {
        final s = _session;
        return Column(
          children: [
            AppButton(label: 'Shuffle', onPressed: _melanger, grand: true),
            if (s.demarre) ...[
              CardView(
                session: s,
                exercices: exercices,
                penalite: _penalite,
                record: _record,
              ),
              StatusBar(session: s),
              if (s.actif) _commandes(s),
            ],
          ],
        );
      },
    );
  }

  // Anterior, Pausa et Siguiente
  Widget _commandes(TrainingSession s) {
    return Column(
      children: [
        AppButton(
          label: 'Next',
          onPressed: s.enPause ? null : s.suivante,
          grand: true,
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: AppButton(
                label: 'Previous',
                onPressed: (s.enPause || s.estPremiere) ? null : s.precedente,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: AppButton(
                label: s.enPause ? 'Resume' : 'Pause',
                onPressed: s.basculerPause,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// Logo D.O.P. qui clignote comme sur le site
class _ClignotantLogo extends StatefulWidget {
  const _ClignotantLogo();

  @override
  State<_ClignotantLogo> createState() => _ClignotantLogoState();
}

class _ClignotantLogoState extends State<_ClignotantLogo> {
  bool _visible = true;
  late final Timer _minuterie;

  @override
  void initState() {
    super.initState();
    _minuterie = Timer.periodic(const Duration(milliseconds: 500), (_) {
      setState(() => _visible = !_visible);
    });
  }

  @override
  void dispose() {
    _minuterie.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: _visible ? 1 : 0,
      child: const Text(
        ' D.O.P. ',
        style: TextStyle(
          fontFamily: fontTitre,
          fontVariations: poidsGras,
          fontSize: 17,
          color: AppColors.accent,
        ),
      ),
    );
  }
}

class _Titre extends StatelessWidget {
  const _Titre();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 24),
      child: Text(
        'THE DECK OF PAIN !!!!11`!',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: fontTitre,
          fontVariations: poidsGras,
          fontSize: 26,
        ),
      ),
    );
  }
}

class _PiedDePage extends StatelessWidget {
  const _PiedDePage();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(0, 32, 0, 24),
      child: Text(
        '© 2026 Guillermo Perez',
        textAlign: TextAlign.center,
        style: TextStyle(color: AppColors.muted, fontSize: 14),
      ),
    );
  }
}
