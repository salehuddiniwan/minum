import 'package:flutter/material.dart';

import '../models/water_log.dart';

// Placeholder so the app compiles. Rusyaidi replaces this file in step 1.3.
// The constructor is already the real one, so Adli's list can open it.
class LogFormScreen extends StatelessWidget {
  final WaterLog? log; // null = add, a log = edit
  final List<DateTime> takenDates; // days that already have a log
  const LogFormScreen({super.key, this.log, this.takenDates = const []});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(log == null ? 'Add log' : 'Edit log')),
      body: const Center(child: Text('Form: coming in step 1.3')),
    );
  }
}