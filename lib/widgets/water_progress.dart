
import 'package:flutter/material.dart';

import '../models/water_log.dart';

// Core item 7: one custom widget used in two places,
// every list card and the detail screen.
class WaterProgress extends StatelessWidget {
  final WaterLog log;
  final double barHeight; // the detail screen asks for a bigger bar
  const WaterProgress({super.key, required this.log, this.barHeight = 8});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(barHeight), // rounded ends
          child: LinearProgressIndicator(
            value: log.progress,
            minHeight: barHeight,
            color: log.goalMet
                ? Colors.green
                : null, // green once the goal is met
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '${log.glasses} / ${log.goal} glasses · '
          '${log.litres.toStringAsFixed(2)} L',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
