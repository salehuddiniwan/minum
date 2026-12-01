// lib/models/water_log.dart
class WaterLog {
  final String id;
  DateTime date;
  int glasses;
  int goal;
  int glassSizeMl;
  String note;

  WaterLog({
    required this.id,
    required this.date,
    required this.glasses,
    this.goal = 8,
    this.glassSizeMl = 250,
    this.note = '',
  });

  // Worked out from the fields, never saved, so never out of date.
  double get progress =>
      goal == 0 ? 0 : (glasses / goal).clamp(0.0, 1.0).toDouble();
  bool get goalMet => glasses >= goal;
  double get litres => glasses * glassSizeMl / 1000;
  String get dateLabel => '${date.day}/${date.month}/${date.year}';

  // Object -> Map, so it can become JSON text for saving.
  Map<String, dynamic> toJson() => {
    'id': id,
    'date': date.toIso8601String(),
    'glasses': glasses,
    'goal': goal,
    'glassSizeMl': glassSizeMl,
    'note': note,
  };

  // Map -> object, used when loading the saved text back.
  factory WaterLog.fromJson(Map<String, dynamic> j) => WaterLog(
    id: j['id'] as String,
    date: DateTime.parse(j['date'] as String),
    glasses: j['glasses'] as int,
    goal: j['goal'] as int? ?? 8,
    glassSizeMl: j['glassSizeMl'] as int? ?? 250,
    note: j['note'] as String? ?? '',
  );
}