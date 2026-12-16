
import 'package:flutter/material.dart';

import '../models/water_log.dart';
import '../services/log_storage.dart';
import '../widgets/goal_badge.dart';
import '../widgets/stats_card.dart';
import '../widgets/water_progress.dart';
import 'log_detail_screen.dart';
import 'log_form_screen.dart';

// The Logs tab. This screen owns the list of logs and is the only screen
// that saves it: the detail and form screens hand their changes back to it.
class LogListScreen extends StatefulWidget {
  const LogListScreen({super.key});

  @override
  State<LogListScreen> createState() => _LogListScreenState();
}

class _LogListScreenState extends State<LogListScreen> {
  final _storage = LogStorage();
  List<WaterLog> _logs = [];
  String _query = '';
  String _filter = 'All'; // 'All', 'Goal met' or 'Below goal'

  @override
  void initState() {
    super.initState();
    _storage.load().then((logs) {
      if (mounted) setState(() => _logs = logs);
    });
  }

  // Call after every add, edit, delete and undo.
  Future<void> _saveAll() async {
    _logs.sort((a, b) => b.date.compareTo(a.date)); // newest day first
    await _storage.save(_logs);
  }

  // Search and filter never change _logs; they only decide what is shown.
  List<WaterLog> get _visible => _logs.where((log) {
    final q = _query.toLowerCase();
    final textOk =
        log.note.toLowerCase().contains(q) || log.dateLabel.contains(q);
    final chipOk =
        _filter == 'All' ||
        (_filter == 'Goal met' && log.goalMet) ||
        (_filter == 'Below goal' && !log.goalMet);
    return textOk && chipOk;
  }).toList();

  Future<void> _addLog() async {
    final newLog = await Navigator.push<WaterLog>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            LogFormScreen(takenDates: _logs.map((l) => l.date).toList()),
      ),
    );
    if (newLog == null) return; // user pressed back without saving
    setState(() => _logs.add(newLog));
    await _saveAll();
  }

  void _openDetail(WaterLog log) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LogDetailScreen(
          log: log,
          // every other day's date, so the form can block duplicates
          takenDates: _logs
              .where((l) => l.id != log.id)
              .map((l) => l.date)
              .toList(),
          onSave: _replaceLog,
          onDelete: _removeLog,
        ),
      ),
    );
  }

  void _replaceLog(WaterLog edited) {
    final i = _logs.indexWhere((l) => l.id == edited.id);
    setState(() => _logs[i] = edited);
    _saveAll();
  }

  void _removeLog(WaterLog log) {
    setState(() => _logs.removeWhere((l) => l.id == log.id));
    _saveAll();
  }

  // E4: a swiped card is deleted at once, and UNDO puts it back.
  void _swipeDelete(WaterLog log) {
    _removeLog(log);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Log for ${log.dateLabel} deleted'),
          persist:
              false, // without this, a SnackBar with an action never closes
          action: SnackBarAction(
            label: 'UNDO',
            onPressed: () {
              setState(() => _logs.add(log)); // the same object comes back
              _saveAll(); // re-sorts and saves
            },
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visible; // worked out once per build
    return Scaffold(
      appBar: AppBar(title: const Text('MINUM')),
      floatingActionButton: FloatingActionButton(
        onPressed: _addLog,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 0),
            child: StatsCard(
              logs: _logs,
            ), // E3: all logs, not just the shown ones
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search note or date',
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Wrap(
              spacing: 8,
              children: [
                for (final f in ['All', 'Goal met', 'Below goal'])
                  ChoiceChip(
                    label: Text(f),
                    selected: _filter == f,
                    onSelected: (_) => setState(() => _filter = f),
                  ),
              ],
            ),
          ),
          Expanded(
            child: _logs.isEmpty
                ? const _EmptyMessage(
                    icon: Icons.water_drop_outlined,
                    text: 'No logs yet. Tap + to add today.',
                  )
                : visible.isEmpty
                ? const _EmptyMessage(
                    icon: Icons.search_off,
                    text: 'No day matches your search.',
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 88),
                    itemCount: visible.length,
                    itemBuilder: (context, i) {
                      final log = visible[i];
                      return Dismissible(
                        key: ValueKey(log.id), // which card left
                        direction: DismissDirection.endToStart,
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        onDismissed: (_) => _swipeDelete(log),
                        child: _LogCard(
                          log: log,
                          onTap: () => _openDetail(log),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// One card per day: the date, the WaterProgress bar and the note.
class _LogCard extends StatelessWidget {
  final WaterLog log;
  final VoidCallback onTap;
  const _LogCard({required this.log, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        title: Text(
          log.dateLabel,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            WaterProgress(log: log),
            if (log.note.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(log.note, style: const TextStyle(color: Colors.black54)),
            ],
          ],
        ),
        trailing: GoalBadge(log: log), // E8
      ),
    );
  }
}

// A big grey icon above a line of text, for when there is nothing to list.
class _EmptyMessage extends StatelessWidget {
  final IconData icon;
  final String text;
  const _EmptyMessage({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 56, color: Colors.black26),
          const SizedBox(height: 12),
          Text(text, style: const TextStyle(color: Colors.black54)),
        ],
      ),
    );
  }
}
