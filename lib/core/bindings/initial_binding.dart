import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:watchapp/modules/dashboard_module/controller/dashboard_controller.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/auth_module/controllers/auth_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/coach_module/controllers/coach_chat_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/health_metrics_module/controllers/nutrition_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/controllers/mood_tracker_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/controllers/medication_reminder_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/controllers/notification_settings_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/controllers/request_prescription_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/reports_module/controllers/report_controller.dart';
import 'package:watchapp/modules/health_module/controller/health_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    try {
      // Independent controllers first
      Get.put(AuthController());
      Get.put(ThemeController());

      Get.put(HealthController());
      Get.put(DashboardController());

      Get.put(ReportController());

      Get.put(RequestPrescriptionController());
      Get.put(CoachChatController());
      Get.put(NutritionController());
      Get.put(MoodTrackerController());

      // Medication reminder controllers - register MedicationReminderController first
      Get.put(MedicationReminderController());
      Get.put(NotificationSettingsController());
    } catch (e, stackTrace) {
      debugPrint('Error initializing bindings: $e');
      debugPrint('Stack trace: $stackTrace');
      if (kDebugMode) {
        rethrow;
      }
    }
  }
}
