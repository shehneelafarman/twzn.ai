import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:get/get.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/wellness_module/models/mood_data.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/wellness_module/services/mood_storage_service.dart';

class WellnessController extends GetxController {
  final RxList<MoodData> moodHistory = <MoodData>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    final stored = await MoodStorageService.instance.loadHistory();
    if (stored.isEmpty) {
      final seeded = _seedRandomHistory();
      moodHistory.assignAll(seeded);
      await MoodStorageService.instance.saveHistory(seeded);
    } else {
      moodHistory.assignAll(stored);
    }
  }

  List<MoodData> _seedRandomHistory() {
    final rnd = Random();
    return List.generate(30, (i) {
      final day = DateTime.now().subtract(Duration(days: 29 - i));
      final mood = 1 + rnd.nextInt(10); // 1-10 scale
      return MoodData(day, mood);
    });
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  /// Record a mood value for today.
  /// - If today already exists, update the latest entry.
  /// - If a new day, append and trim to 30 entries (pop first).
  Future<void> recordMood(int moodValue) async {
    final now = DateTime.now();
    if (moodHistory.isNotEmpty && _isSameDay(moodHistory.last.date, now)) {
      moodHistory[moodHistory.length - 1] = MoodData(now, moodValue);
    } else {
      moodHistory.add(MoodData(now, moodValue));
      if (moodHistory.length > 30) {
        moodHistory.removeAt(0);
      }
    }
    await MoodStorageService.instance.saveHistory(moodHistory);
  }

  double get averageMood {
    if (moodHistory.isEmpty) return 0;
    final total = moodHistory.fold<int>(0, (sum, e) => sum + e.moodValue);
    return total / moodHistory.length;
  }

  String get trendLabel {
    if (moodHistory.length < 2) return 'Stable';
    final diff = moodHistory.last.moodValue - moodHistory.first.moodValue;
    if (diff > 0) return 'Improving';
    if (diff < 0) return 'Declining';
    return 'Stable';
  }

  List<FlSpot> get spots => moodHistory.asMap().entries
      .map((entry) => FlSpot(entry.key.toDouble(), entry.value.moodValue.toDouble()))
      .toList();
}
