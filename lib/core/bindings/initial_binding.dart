import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:watchapp/modules/dashboard_module/controller/dashboard_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/wellness_module/controllers/welness_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/nutrition_module/controllers/nutrition_controller.dart';
import 'package:watchapp/modules/health_module/controller/health_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    try {
      Get.lazyPut<DashboardController>(() => DashboardController());
      Get.put(HealthController());
      Get.put(WellnessController());
      Get.put(NutritionController());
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
