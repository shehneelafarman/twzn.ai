import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:watchapp/modules/dashboard_module/controller/dashboard_controller.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/coach_module/controllers/welness_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/health_metrics_module/controllers/nutrition_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/controllers/mood_tracker_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/controllers/profile_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/reports_module/controllers/report_controller.dart';
import 'package:watchapp/modules/health_module/controller/health_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    try {
      Get.put(ThemeController());
      Get.lazyPut<DashboardController>(() => DashboardController());
      Get.put(HealthController());
      Get.put(WellnessController());
      Get.put(NutritionController());
      Get.put(MoodTrackerController());
      Get.put(ReportController());
      Get.put(ProfileController());
    } catch (e, stackTrace) {
      debugPrint('Error initializing bindings: $e');
      debugPrint('Stack trace: $stackTrace');
      // Re-throw in debug mode, but handle gracefully in release
      if (kDebugMode) {
        rethrow;
      }
    }
  }
}
