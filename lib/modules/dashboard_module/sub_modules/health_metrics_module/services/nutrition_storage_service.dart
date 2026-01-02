import 'dart:developer';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/health_metrics_module/models/meal_entry.dart';

/// Persists meals by date. Keyed by ISO date (yyyy-MM-dd), value is List<Map>.
class NutritionStorageService {
  NutritionStorageService._();

  static final NutritionStorageService instance = NutritionStorageService._();
  static const _boxName = 'nutrition_meals';

  Box<dynamic>? _box;

  Future<void> _ensureBox() async {
    if (_box != null && _box!.isOpen) return;
    await Hive.initFlutter();
    _box = await Hive.openBox<dynamic>(_boxName);
  }

  String _dateKey(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  Future<List<MealEntry>> loadMealsFor(DateTime date) async {
    await _ensureBox();
    final key = _dateKey(date);
    final raw = _box?.get(key);
    if (raw is List) {
      return raw
          .whereType<Map>()
          .map((e) => MealEntry.fromMap(e))
          .where((e) => e != null)
          .cast<MealEntry>()
          .toList();
    }
    return [];
  }

  Future<void> saveMealsFor(DateTime date, List<MealEntry> meals) async {
    try {
      await _ensureBox();
      final key = _dateKey(date);
      final data = meals.map((e) => e.toMap()).toList();
      await _box?.put(key, data);
    } catch (e, s) {
      log('Failed saving meals: $e\n$s');
    }
  }
}
