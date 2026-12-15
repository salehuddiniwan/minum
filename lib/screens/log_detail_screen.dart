import 'package:material_ui/material_ui.dart';

import '../models/water_log.dart';
import '../widgets/goal_badge.dart';
import '../widgets/water_progress.dart';
import 'log_form_screen.dart';

// One day in full, with Edit and Delete in the AppBar.
// It keeps its own copy of the log (_log), so an edit shows straight away.
class LogDetailScreen extends StatefulWidget {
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
  State<LogDetailScreen> createState() => _LogDetailScreenState();
}

class _LogDetailScreenState extends State<LogDetailScreen> {
  late WaterLog _log = widget.log;

  Future<void> _edit() async {
    final edited = await Navigator.push<WaterLog>(
      context,
      MaterialPageRoute(
        builder: (_) => LogFormScreen(log: _log, takenDates: widget.takenDates),
      ),
    );
    if (edited == null) return;
    setState(() => _log = edited); // redraw this screen
    widget.onSave(edited); // update the list and save
  }

  Future<void> _confirmDelete() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete this log?'),
        content: Text('The log for ${_log.dateLabel} will be removed.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return; // Cancel, or tapped outside
    widget.onDelete(_log);
    Navigator.pop(context); // back to the list
  }

  @override
  Widget build(BuildContext context) {
    final log = _log;
    return Scaffold(
      appBar: AppBar(
        title: Text(log.dateLabel),
        actions: [
          IconButton(
            tooltip: 'Edit',
            icon: const Icon(Icons.edit),
            onPressed: _edit,
          ),
          IconButton(
            tooltip: 'Delete',
            icon: const Icon(Icons.delete),
            onPressed: _confirmDelete,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          log.dateLabel,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      GoalBadge(log: log), // E8, next to the date
                    ],
                  ),
                  const SizedBox(height: 12),
                  WaterProgress(log: log, barHeight: 16),
                ],
              ),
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