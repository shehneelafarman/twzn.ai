import 'dart:developer';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/wellness_module/models/mood_data.dart';

/// Simple Hive-backed storage for mood history.
/// Keeps a single box with one key `entries` storing a List<Map>.
class MoodStorageService {
  MoodStorageService._();

  static final MoodStorageService instance = MoodStorageService._();
  static const _boxName = 'mood_history';
  static const _entriesKey = 'entries';

  Box<dynamic>? _box;

  Future<void> init() async {
    if (_box != null && _box!.isOpen) return;
    await Hive.initFlutter();
    _box = await Hive.openBox<dynamic>(_boxName);
  }

  Future<List<MoodData>> loadHistory() async {
    await init();
    final raw = _box?.get(_entriesKey);
    if (raw is List) {
      return raw
          .whereType<Map>()
          .map((e) => MoodData.fromMap(e))
          .where((e) => e != null)
          .cast<MoodData>()
          .toList();
    }
    return [];
  }

  Future<void> saveHistory(List<MoodData> items) async {
    try {
      await init();
      final data = items.map((e) => e.toMap()).toList();
      await _box?.put(_entriesKey, data);
    } catch (e, s) {
      log('Failed saving mood history: $e\n$s');
    }
  }
}
