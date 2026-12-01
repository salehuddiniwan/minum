import 'water_log.dart';

// 5 fake days so Milestone 1 has something to show.
final List<WaterLog> dummyLogs = [
  WaterLog(id: '1', date: DateTime(2026, 12, 1), glasses: 8, note: 'Gym day'),
  WaterLog(id: '2', date: DateTime(2026, 11, 30), glasses: 5),
  WaterLog(
    id: '3',
    date: DateTime(2026, 11, 29),
    glasses: 7,
    note: 'Class all day',
  ),
  WaterLog(
    id: '4',
    date: DateTime(2026, 11, 28),
    glasses: 3,
    note: 'Forgot my bottle',
  ),
  WaterLog(id: '5', date: DateTime(2026, 11, 27), glasses: 10, goal: 10),
];