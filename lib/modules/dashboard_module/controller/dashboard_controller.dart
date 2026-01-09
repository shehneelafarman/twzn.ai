import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/views/profile_screen.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/reports_module/views/reports_screen.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/health_metrics_module/views/health_metrics_screen.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/coach_module/views/coach_screen.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/views/home_screen.dart';
import 'package:watchapp/modules/dashboard_module/views/widgets/dashboard_widgets.dart';
import 'package:watchapp/modules/health_module/controller/health_controller.dart';
import 'package:watchapp/modules/health_module/service/health_service.dart';

// Import dialog methods
import 'package:watchapp/modules/dashboard_module/views/widgets/dashboard_widgets.dart' show showHealthConnectDialog, showHealthKitEntitlementDialog;

class DashboardController extends GetxController {
  var currentIndex = 0.obs;

 final HealthController healthController = Get.find();

  @override
  void onInit() {
    super.onInit();
    // Reset index whenever dashboard is opened
    currentIndex.value = 0;
  }

  void changeTab(int index) {
    currentIndex.value = index;
  }

  // all pages - lazy loaded to avoid circular dependency
  List<Widget> get screens => [
    HomeScreen(),
    HealthMetricsScreen(),
    CoachScreen(),
    ReportsScreen(),
    ProfileScreen(),
  ];

  //   health initialization
  Future<void> healthDataInitialization(BuildContext context) async {
    
    final service = HealthService();
    log('DASHBOARD: Initializing health data...');
    healthController.isDateLoading.value = true;
    healthController.healthConnectionError.value = null;

    await healthController.requestAndroidRuntimePermissions();

    try {
      debugPrint('DASHBOARD: Requesting health permissions...');
      final granted = await service.requestPermissions();
      debugPrint('DASHBOARD: Permission request result: $granted');
      if (!granted) {
        healthController.isDateLoading.value = false;
        healthController.healthConnectionError.value =
            'Health permissions were not granted.\nPlease enable them in system settings.';
        healthController.healthSummary.value = null;

        return;
      }

      final summary = await service.fetchTodaySummary();

      healthController.healthSummary.value = summary;
      healthController.isDateLoading.value = false;
      if (summary == null) {
        healthController.healthConnectionError.value =
            'No health data available for today.\n\n'
            'Make sure:\n'
            '• Health Connect has apps connected\n'
            '• Your fitness apps are syncing data to Health Connect\n'
            '• You have some activity data for today';
      }
    } catch (e, s) {
      log('DASHBOARD: Error fetching health data: $e\n$s');

      // Check if the error is about Health Connect not being available
      final errorMessage = e.toString();
      if (errorMessage.contains('Google Health Connect is not available') ||
          errorMessage.contains('Health Connect is not available')) {
        // Show dialog for Health Connect installation

        showHealthConnectDialog(context);
      } else if (errorMessage.contains('Missing com.apple.developer.healthkit entitlement')) {
        // On iOS, the app was built without the HealthKit capability / entitlement.
        // Show a clear dialog so the user knows this is an app configuration issue.

        showHealthKitEntitlementDialog(context);
      }

      healthController.isDateLoading.value = false;
      healthController.healthConnectionError.value = 'Failed to load health data.';
      healthController.healthSummary.value = null;
    }
  }
}
