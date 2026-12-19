// Un entrainement termine, avec sa date et sa duree en secondes
class Workout {
  const Workout({required this.date, required this.secondes});

  final DateTime date;
  final int secondes;

  Map<String, dynamic> toJson() => {
        'date': date.toIso8601String(),
        'secondes': secondes,
      };

  factory Workout.fromJson(Map<String, dynamic> json) => Workout(
        date: DateTime.parse(json['date'] as String),
        secondes: json['secondes'] as int,
      );
}

// Duree au format mm:ss
String formaterDuree(int secondes) {
  final mm = (secondes ~/ 60).toString().padLeft(2, '0');
  final ss = (secondes % 60).toString().padLeft(2, '0');
  return '$mm:$ss';
}

// Date au format AAAA-MM-JJ HH:MM
String formaterDate(DateTime d) {
  String deux(int n) => n.toString().padLeft(2, '0');
  return '${d.year}-${deux(d.month)}-${deux(d.day)} ${deux(d.hour)}:${deux(d.minute)}';
}
