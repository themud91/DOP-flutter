import 'package:flutter/material.dart';

import '../models/workout.dart';
import '../services/history_storage.dart';
import '../theme.dart';

// Ecran History avec la meilleure marque et la liste des entrainements
class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<Workout>? _liste;

  @override
  void initState() {
    super.initState();
    _recharger();
  }

  Future<void> _recharger() async {
    final liste = await HistoryStorage.charger();
    if (mounted) setState(() => _liste = liste);
  }

  Future<void> _effacer() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        content: const Text('Delete all history?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await HistoryStorage.effacer();
    _recharger();
  }

  @override
  Widget build(BuildContext context) {
    final liste = _liste;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.bg,
        foregroundColor: AppColors.accent,
        title: const Text(
          'History',
          style: TextStyle(fontFamily: fontTitre, fontVariations: poidsGras),
        ),
        actions: [
          if (liste != null && liste.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: 'Delete history',
              onPressed: _effacer,
            ),
        ],
      ),
      body: liste == null
          ? const SizedBox.shrink()
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: liste.isEmpty ? _vide() : _contenu(liste),
              ),
            ),
    );
  }

  Widget _vide() {
    return const Center(
      child: Text('No workouts yet.', style: TextStyle(color: AppColors.muted)),
    );
  }

  Widget _contenu(List<Workout> liste) {
    final meilleur = liste.reduce((a, b) => a.secondes <= b.secondes ? a : b);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _carteRecord(meilleur),
        const SizedBox(height: 24),
        Text(
          'Workouts ${liste.length}',
          style: const TextStyle(
            fontFamily: fontTitre,
            fontVariations: poidsGras,
            fontSize: 16,
            color: AppColors.muted,
          ),
        ),
        const SizedBox(height: 12),
        for (final w in liste) _ligne(w, identical(w, meilleur)),
      ],
    );
  }

  Widget _carteRecord(Workout meilleur) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.accent),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          const Text(
            'Best time',
            style: TextStyle(fontFamily: fontTitre, fontSize: 18),
          ),
          const SizedBox(height: 8),
          Text(
            formaterDuree(meilleur.secondes),
            style: const TextStyle(color: AppColors.accent, fontSize: 40),
          ),
          Text(
            formaterDate(meilleur.date),
            style: const TextStyle(color: AppColors.muted),
          ),
        ],
      ),
    );
  }

  Widget _ligne(Workout w, bool record) {
    final couleur = record ? AppColors.accent : AppColors.text;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(formaterDate(w.date), style: TextStyle(color: couleur)),
          Text(formaterDuree(w.secondes), style: TextStyle(color: couleur, fontSize: 18)),
        ],
      ),
    );
  }
}
