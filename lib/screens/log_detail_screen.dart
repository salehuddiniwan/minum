import 'package:flutter/material.dart';

import '../models/water_log.dart';
import '../widgets/water_progress.dart';

// One day in full. Week 1: every field. Edit and Delete come in Week 2.
class LogDetailScreen extends StatelessWidget {
  final WaterLog log;
  final List<DateTime> takenDates;
  final void Function(WaterLog) onSave; // list screen's _replaceLog
  final void Function(WaterLog) onDelete; // list screen's _removeLog
  const LogDetailScreen({
    super.key,
    required this.log,
    required this.takenDates,
    required this.onSave,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(log.dateLabel)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: WaterProgress(log: log, barHeight: 16),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                _row(Icons.calendar_today, 'Date', log.dateLabel),
                _row(Icons.local_drink, 'Glasses drunk', '${log.glasses}'),
                _row(Icons.flag, 'Daily goal', '${log.goal} glasses'),
                _row(Icons.straighten, 'Glass size', '${log.glassSizeMl} ml'),
                _row(
                  Icons.water_drop,
                  'Total',
                  '${log.litres.toStringAsFixed(2)} litres',
                ),
                _row(Icons.notes, 'Note', log.note.isEmpty ? '-' : log.note),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(IconData icon, String label, String value) => ListTile(
    leading: Icon(icon),
    title: Text(label),
    trailing: Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
  );
}
