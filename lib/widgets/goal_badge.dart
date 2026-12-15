import 'package:material_ui/material_ui.dart ';

import '../models/water_log.dart';

// E8: a small coloured label on every list card and on the detail screen.
class GoalBadge extends StatelessWidget {
  final WaterLog log;
  const GoalBadge({super.key, required this.log});

  @override
  Widget build(BuildContext context) {
    String label;
    Color color;
    if (log.goalMet) {
      label = 'Goal met';
      color = Colors.green;
    } else if (log.progress >= 0.75) {
      label = 'Almost';
      color = Colors.orange;
    } else {
      label = 'Low';
      color = Colors.red;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withAlpha(40), // light tint of the same colour
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.bold),
      ),
    );
  }
}