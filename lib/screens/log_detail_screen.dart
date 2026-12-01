import 'package:flutter/material.dart';

import '../models/water_log.dart';

// Placeholder so the app compiles. Imran replaces this file in step 1.4.
// The constructor is already the real one, so Adli's list can open it.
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
      body: const Center(child: Text('Detail: coming in step 1.4')),
    );
  }
}