// lib/services/log_storage.dart
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/water_log.dart';

// shared_preferences stores only text, so saving is
// objects -> Maps -> one JSON string, and loading is the reverse.
class LogStorage {
  static const _key = 'water_logs';

  Future<List<WaterLog>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key); // null on first launch
    if (raw == null) return [];
    return (jsonDecode(raw) as List)
        .map((j) => WaterLog.fromJson(j as Map<String, dynamic>))
        .toList();
  }

  Future<void> save(List<WaterLog> logs) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _key,
      jsonEncode(logs.map((l) => l.toJson()).toList()),
    );
  }
}