import 'package:material_ui/material_ui.dart';
import '../models/water_log.dart';

// One form for both jobs: no log = add, a log = edit.
// Milestone 1: all the inputs. Saving comes in Milestone 2.
class LogFormScreen extends StatefulWidget {
  final WaterLog? log; // null = add, a log = edit
  final List<DateTime> takenDates; // days that already have a log
  const LogFormScreen({super.key, this.log, this.takenDates = const []});

  @override
  State<LogFormScreen> createState() => _LogFormScreenState();
}

class _LogFormScreenState extends State<LogFormScreen> {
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
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Saving comes in Milestone 2')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.log == null ? 'Add log' : 'Edit log')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFormField(
            controller: _dateCtrl,
            readOnly: true,
            onTap: _pickDate,
            decoration: const InputDecoration(
              labelText: 'Date',
              suffixIcon: Icon(Icons.calendar_today),
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _glasses,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Glasses drunk'),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _goal,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Daily goal'),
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
    );
  }
}