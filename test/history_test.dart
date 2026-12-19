import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:deck_of_pain/models/workout.dart';
import 'package:deck_of_pain/services/history_storage.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('formatage de la duree', () {
    expect(formaterDuree(0), '00:00');
    expect(formaterDuree(1245), '20:45');
    expect(formaterDuree(4512), '75:12');
  });

  test('aller retour JSON', () {
    final w = Workout(date: DateTime(2026, 12, 18, 19, 30), secondes: 1245);
    final copie = Workout.fromJson(w.toJson());
    expect(copie.date, w.date);
    expect(copie.secondes, 1245);
  });

  test('ajout, record, ordre et effacement', () async {
    expect(await HistoryStorage.charger(), isEmpty);

    final premier = Workout(date: DateTime(2026, 12, 1), secondes: 1500);
    expect(await HistoryStorage.ajouter(premier), isTrue);

    final plusLent = Workout(date: DateTime(2026, 12, 2), secondes: 1600);
    expect(await HistoryStorage.ajouter(plusLent), isFalse);

    final plusRapide = Workout(date: DateTime(2026, 12, 3), secondes: 1400);
    expect(await HistoryStorage.ajouter(plusRapide), isTrue);

    final liste = await HistoryStorage.charger();
    expect(liste.map((w) => w.secondes), [1400, 1600, 1500]);

    await HistoryStorage.effacer();
    expect(await HistoryStorage.charger(), isEmpty);
  });
}
