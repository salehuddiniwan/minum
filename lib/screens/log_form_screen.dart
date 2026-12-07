import 'package:flutter/material.dart';

import '../models/water_log.dart';

// One form for both jobs: no log = add, a log = edit.
// It never touches storage: it hands the finished WaterLog back.
class LogFormScreen extends StatefulWidget {
  final WaterLog? log; // null = add, a log = edit
  final List<DateTime> takenDates; // days that already have a log
  const LogFormScreen({super.key, this.log, this.takenDates = const []});

  @override
  State<LogFormScreen> createState() => _LogFormScreenState();
}

class _LogFormScreenState extends State<LogFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late DateTime _date;
  late int _glassSize;
  late final TextEditingController _dateCtrl, _glasses, _goal, _note;

  @override
  void initState() {
    super.initState();
    final log = widget.log; // fill the boxes when editing
    _date = log?.date ?? DateUtils.dateOnly(DateTime.now());
    _glassSize = log?.glassSizeMl ?? 250;
    _dateCtrl = TextEditingController(
      text: '${_date.day}/${_date.month}/${_date.year}',
    );
    _glasses = TextEditingController(text: '${log?.glasses ?? 0}');
    _goal = TextEditingController(text: '${log?.goal ?? 8}');
    _note = TextEditingController(text: log?.note ?? '');
  }

  @override
  void dispose() {
    for (final c in [_dateCtrl, _glasses, _goal, _note]) {
      c.dispose();
    }
    super.dispose();
  }

  // Rules 1 and 2: glasses 0-30, goal 1-20, whole numbers only.
  String? _wholeNumber(String? v, int min, int max) {
    final n = int.tryParse(v ?? '');
    if (n == null) return 'Enter a whole number';
    if (n < min || n > max) return 'Must be between $min and $max';
    return null;
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2024),
      lastDate: DateTime.now(), // no logs for future days
    );
    if (picked == null) return;
    setState(() {
      _date = picked;
      _dateCtrl.text = '${picked.day}/${picked.month}/${picked.year}';
    });
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return; // shows the red errors
    final log = WaterLog(
      id: widget.log?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      date: _date,
      glasses: int.parse(_glasses.text),
      goal: int.parse(_goal.text),
      glassSizeMl: _glassSize,
      note: _note.text.trim(),
    );
    Navigator.pop(
      context,
      log,
    ); // give the log back to the screen that opened us
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.log == null ? 'Add log' : 'Edit log')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Rule 3: only one log per day. The date box opens a calendar.
            TextFormField(
              controller: _dateCtrl,
              readOnly: true,
              onTap: _pickDate,
              decoration: const InputDecoration(
                labelText: 'Date',
                suffixIcon: Icon(Icons.calendar_today),
              ),
              validator: (_) =>
                  widget.takenDates.any((d) => DateUtils.isSameDay(d, _date))
                  ? 'This day already has a log'
                  : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _glasses,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Glasses drunk'),
              validator: (v) => _wholeNumber(v, 0, 30),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _goal,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Daily goal'),
              validator: (v) => _wholeNumber(v, 1, 20),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<int>(
              initialValue: _glassSize,
              decoration: const InputDecoration(labelText: 'Glass size'),
              items: [
                for (final ml in [200, 250, 330, 500])
                  DropdownMenuItem(value: ml, child: Text('$ml ml')),
              ],
              onChanged: (ml) => setState(() => _glassSize = ml ?? _glassSize),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _note,
              decoration: const InputDecoration(labelText: 'Note (optional)'),
            ),
            const SizedBox(height: 24),
            FilledButton(onPressed: _save, child: const Text('Save')),
          ],
        ),
      ),
    );
  }
}