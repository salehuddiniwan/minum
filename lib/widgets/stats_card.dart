import 'package:flutter/material.dart';

import '../models/water_log.dart';

// E3: three numbers worked out from all logs (not just the filtered ones).
class StatsCard extends StatelessWidget {
  final List<WaterLog> logs;
  const StatsCard({super.key, required this.logs});

  @override
  Widget build(BuildContext context) {
    if (logs.isEmpty) return const SizedBox.shrink(); // nothing to count
    final avg = logs.fold<int>(0, (sum, l) => sum + l.glasses) / logs.length;
    final daysMet = logs.where((l) => l.goalMet).length;
    final litres = logs.fold<double>(0, (sum, l) => sum + l.litres);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _stat('Avg / day', avg.toStringAsFixed(1)),
            _stat('Goal met', '$daysMet / ${logs.length} days'),
            _stat('Total', '${litres.toStringAsFixed(1)} L'),
          ],
        ),
      ),
    );
  }

  Widget _stat(String label, String value) => Column(
    children: [
      Text(
        value,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      Text(label),
    ],
  );
}