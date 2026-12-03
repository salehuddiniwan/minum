import 'package:flutter/material.dart';

import '../models/dummy_logs.dart';
import '../models/water_log.dart';
import '../widgets/water_progress.dart';
import 'log_detail_screen.dart';
import 'log_form_screen.dart';

// The Logs tab. This screen owns the list of logs: the detail and
// form screens hand their changes back to it.
class LogListScreen extends StatefulWidget {
  const LogListScreen({super.key});

  @override
  State<LogListScreen> createState() => _LogListScreenState();
}

class _LogListScreenState extends State<LogListScreen> {
  // Week 1: start from the dummy days. Week 2 loads the saved logs instead.
  final List<WaterLog> _logs = [...dummyLogs];

  void _addLog() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            LogFormScreen(takenDates: _logs.map((l) => l.date).toList()),
      ),
    );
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
  }

  void _removeLog(WaterLog log) {
    setState(() => _logs.removeWhere((l) => l.id == log.id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MINUM')),
      floatingActionButton: FloatingActionButton(
        onPressed: _addLog,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 88),
        itemCount: _logs.length,
        itemBuilder: (context, i) =>
            _LogCard(log: _logs[i], onTap: () => _openDetail(_logs[i])),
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
            if (log.note.isNotEmpty) Text(log.note),
          ],
        ),
      ),
    );
  }
}