import 'package:flutter/material.dart';

import 'screens/home_shell.dart';

void main() => runApp(const MinumApp());

class MinumApp extends StatelessWidget {
  const MinumApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MINUM',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const HomeShell(),
    );
  }
}