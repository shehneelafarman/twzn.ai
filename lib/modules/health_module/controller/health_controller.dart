import 'dart:async';
import 'dart:io';

import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:watchapp/modules/health_module/service/health_service.dart';

class HealthController extends GetxController {
  Timer? timer;

  RxBool isDateLoading = true.obs;
  RxnString healthConnectionError = RxnString();
  Rxn<HealthSummary> healthSummary = Rxn<HealthSummary>(null);
  RxInt totalSteps = 0.obs;
  RxInt totalSleepMinutes = 0.obs;
  RxInt workoutCount = 0.obs;
  RxDouble totalDistanceInMeter = 0.0.obs;
  RxDouble latestBloodOxygen = 0.0.obs;
  RxDouble totalActiveEnergyKcal = 0.0.obs;

  // VALUES
  RxnDouble avgHeartRate = RxnDouble(null);
  RxnDouble latestHeartValue = RxnDouble(null);

  Future<void> requestAndroidRuntimePermissions() async {
    if (!Platform.isAndroid) return;

    final perms = <Permission>[Permission.activityRecognition, Permission.location];

    for (final p in perms) {
      final status = await p.status;
      if (!status.isGranted) {
        await p.request();
      }
    }
  }

  //   Timer function
  void startPeriodicHealthCheck() {
    // This will be called every 30 seconds
    print("---- Performing periodic health check ----");

    // You could also trigger a silent data refresh here if needed
    // For example: _init();
    // Be careful not to show loading indicators for background refreshes.
  }

  //   formating health data

  String formatHeartRate(HealthSummary s) {
    if (s.avgHeartRate == null) return 'No data';
    // return '${s.avgHeartRate!.toStringAsFixed(0)} bpm (avg)';
    return '${s.avgHeartRate!.toStringAsFixed(0)} bpm (avg)';
  }

  RxString formatHeartRateFromController(HealthSummary s) {
    if (s.avgHeartRate == null) return 'No data'.obs;
    // return '${s.avgHeartRate!.toStringAsFixed(0)} bpm (avg)';
    return '${latestHeartValue.value} bpm (avg)'.obs;
  }

  String formatSteps(HealthSummary s) {
    totalSteps.value = s.totalSteps;

    print("ToTAL STEPS : ${totalSteps.value}");
    return '${s.totalSteps} steps';
  }

  String formatDistance(HealthSummary s) {
    final km = s.distanceMeters / 1000.0;
    return '${km.toStringAsFixed(2)} km';
  }

  String formatEnergy(HealthSummary s) {
    return '${s.activeEnergyKcal.toStringAsFixed(0)} kcal';
  }

  String formatSleep(HealthSummary s) {
    if (s.sleepMinutes <= 0) return 'No data';
    final h = s.sleepMinutes ~/ 60;
    final m = s.sleepMinutes % 60;
    if (h == 0) return '$m min';
    return '${h}h ${m}m';
  }

  String formatSpO2(HealthSummary s) {
    if (s.latestBloodOxygen == null || s.latestBloodOxygen == 0) {
      return 'No data';
    }
    return '${s.latestBloodOxygen!.toStringAsFixed(0)} %';
  }

  String formatWorkouts(HealthSummary s) {
    if (s.workoutCount == 0) return 'No workouts';
    if (s.workoutCount == 1) return '1 workout';
    return '${s.workoutCount} workouts';
  }
}
