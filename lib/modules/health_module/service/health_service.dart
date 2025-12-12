// lib/health_service.dart
import 'dart:developer';
import 'dart:io'; // 👈 ADD THIS
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:health/health.dart';
import 'package:watchapp/modules/health_module/controller/health_controller.dart';

/// Simple summary object you can show on the dashboard.
class HealthSummary {
  final double? avgHeartRate; // bpm
  final int totalSteps;
  final double distanceMeters;
  final double activeEnergyKcal;
  final int sleepMinutes;
  final double? latestBloodOxygen; // %
  final int workoutCount;

  const HealthSummary({
    required this.avgHeartRate,
    required this.totalSteps,
    required this.distanceMeters,
    required this.activeEnergyKcal,
    required this.sleepMinutes,
    required this.latestBloodOxygen,
    required this.workoutCount,
  });
}

class HealthService {
  final Health _health = Health();
  HealthController healthController = Get.find();

  /// The types we care about for the dashboard.
  ///
  /// IMPORTANT:
  /// - On Android (Health Connect / Google Fit) we include DISTANCE_DELTA.
  /// - On iOS (Apple Health) DISTANCE_DELTA is NOT supported, so we skip it.
  List<HealthDataType> get _types {
    final types = <HealthDataType>[
      HealthDataType.HEART_RATE,
      HealthDataType.STEPS,
      HealthDataType.SLEEP_ASLEEP,
      HealthDataType.ACTIVE_ENERGY_BURNED,
      HealthDataType.BASAL_ENERGY_BURNED,
      HealthDataType.BLOOD_OXYGEN,
      HealthDataType.WORKOUT,
    ];

    if (Platform.isAndroid) {
      // ✅ Keep distance for Android (your old behaviour)
      types.add(HealthDataType.DISTANCE_DELTA);
    }

    return types;
  }

  bool _configured = false;

  Future<void> _ensureConfigured() async {
    if (_configured) return;
    await _health.configure();
    _configured = true;
  }

  /// Request READ permissions for the selected types.
  Future<bool> requestPermissions() async {
    debugPrint('HEALTH: requestPermissions() called');
    await _ensureConfigured();

    final types = _types; // 👈 Use platform-aware list
    final permissions = types.map((_) => HealthDataAccess.READ).toList();

    debugPrint('HEALTH: Checking permissions for ${types.length} data types');
    debugPrint('HEALTH: Types requested: ${types.map((t) => t.toString()).join(", ")}');

    bool? hasPermissions = await _health.hasPermissions(types, permissions: permissions);

    hasPermissions ??= false;
    debugPrint('HEALTH: Current permission status: $hasPermissions');

    if (!hasPermissions) {
      try {
        debugPrint('HEALTH: Requesting authorization...');
        final granted = await _health.requestAuthorization(types, permissions: permissions);
        debugPrint('HEALTH: requestAuthorization granted = $granted');

        if (granted) {
          // Double-check permissions after request
          final verified = await _health.hasPermissions(types, permissions: permissions);
          debugPrint('HEALTH: Verified permissions after request: ${verified ?? false}');
          return verified ?? false;
        }

        return granted;
      } catch (e, s) {
        debugPrint('HEALTH: requestAuthorization error: $e');
        log('HEALTH: requestAuthorization error details: $e\n$s');
        return false;
      }
    }

    debugPrint('HEALTH: Permissions already granted');
    return true;
  }

  /// Fetch a simple "today" summary for the dashboard.
  Future<HealthSummary?> fetchTodaySummary() async {
    debugPrint('HEALTH: fetchTodaySummary() called');
    await _ensureConfigured();

    final now = DateTime.now();
    final nowUtc = now.toUtc();
    final startOfDayUtc = DateTime.utc(nowUtc.year, nowUtc.month, nowUtc.day);
    final sevenDaysAgo = startOfDayUtc.subtract(const Duration(days: 7));

    debugPrint(
      'HEALTH: Querying from ${startOfDayUtc.toIso8601String()} to ${nowUtc.toIso8601String()}',
    );
    log('HEALTH: Local time: ${now.toIso8601String()}');

    try {
      final types = _types; // 👈 Use platform-aware list
      var points = await _health.getHealthDataFromTypes(
        types: types,
        startTime: startOfDayUtc,
        endTime: nowUtc,
      );

      debugPrint('HEALTH: Received ${points.length} data points for today');

      if (points.isEmpty) {
        debugPrint('HEALTH: No data for today, checking last 7 days...');
        final recentPoints = await _health.getHealthDataFromTypes(
          types: types,
          startTime: sevenDaysAgo,
          endTime: nowUtc,
        );
        debugPrint('HEALTH: Found ${recentPoints.length} data points in last 7 days');

        if (recentPoints.isEmpty) {
          debugPrint('HEALTH: WARNING - No health data found in Health source.');
          debugPrint('HEALTH: Possible reasons:');
          debugPrint('  - No heart rate data has been recorded in Apple Health');
          debugPrint('  - Permissions were not granted (check Settings > Privacy > Health)');
          debugPrint('  - Health app needs to be opened and data synced');
          debugPrint('  - No compatible health devices/apps are connected');
        } else {
          debugPrint('HEALTH: Data exists but not for today. Using recent data.');
          // Use the recent data instead of returning null
          points = recentPoints;
        }
      }

      if (points.isEmpty) {
        debugPrint('HEALTH: Returning null summary - no data points available');
        return null;
      }

      final Map<HealthDataType, List<HealthDataPoint>> byType = {};
      for (final p in points) {
        byType.putIfAbsent(p.type, () => []).add(p);
      }

      for (final d in points) {
        log(
          'DATA -> type=${d.type}, '
          'value=${d.value}, '
          'unit=${d.unitString}, '
          'from=${d.dateFrom}, '
          'to=${d.dateTo}, '
          'source=${d.sourceDeviceId}/${d.sourceId}',
        );
      }

      // ---- HEART RATE ----
      final hrPoints = byType[HealthDataType.HEART_RATE];
      debugPrint('HEALTH: Checking heart rate data. Total types in result: ${byType.keys.length}');
      if (hrPoints != null && hrPoints.isNotEmpty) {
        debugPrint('HEALTH: Found ${hrPoints.length} heart rate data points');
        final hrValues = hrPoints.map(_valueToDouble).where((v) => v > 0).toList();
        if (hrValues.isNotEmpty) {
          final sum = hrValues.reduce((a, b) => a + b);
          healthController.avgHeartRate.value = sum / hrValues.length;
          debugPrint(
            'HEALTH: Average heart rate calculated: ${healthController.avgHeartRate.value} bpm',
          );
        } else {
          debugPrint('HEALTH: Heart rate points found but all values are 0 or invalid');
        }

        hrPoints.sort((a, b) => a.dateTo.compareTo(b.dateTo));
        final latestValue = hrPoints.last.value;
        if (latestValue is NumericHealthValue) {
          healthController.latestHeartValue.value = latestValue.numericValue.toDouble();
          debugPrint(
            'HEALTH: Latest heart rate: ${healthController.latestHeartValue.value} bpm (from ${hrPoints.last.dateTo})',
          );
        } else {
          debugPrint('HEALTH: Latest heart rate value is not numeric: ${latestValue.runtimeType}');
        }
      } else {
        debugPrint(
          'HEALTH: No heart rate data points found. Available types: ${byType.keys.map((k) => k.toString()).join(", ")}',
        );
        healthController.latestHeartValue.value = 0.0;
        healthController.avgHeartRate.value = null;
      }

      // Only log if we have a value
      if (healthController.latestHeartValue.value != null) {
        debugPrint('The latest heart rate: ${healthController.latestHeartValue.value} bpm');
      } else {
        debugPrint('The latest heart rate: No data available');
      }
      //////////////////////////////////

      // ******************
      // COUNTING TOTAL STEPS
      // ---- STEPS (sum) ----
      int totalSteps = 0;
      final stepPoints = byType[HealthDataType.STEPS];
      if (stepPoints != null) {
        totalSteps = stepPoints.map(_valueToDouble).fold<int>(0, (sum, v) => sum + v.round());
      }

      healthController.totalSteps.value = totalSteps;

      // //////////////////////////////////

      // ******************
      // COUNTING TOTAL DISTANCE IN METER
      // ---- DISTANCE (sum meters) ----
      double distanceMeters = 0;
      // On iOS, DISTANCE_DELTA is not requested, so this will just stay 0.
      final distPoints = byType[HealthDataType.DISTANCE_DELTA];
      if (distPoints != null) {
        distanceMeters = distPoints.map(_valueToDouble).fold<double>(0, (sum, v) => sum + v);
      }

      healthController.totalDistanceInMeter.value = distanceMeters;

      // //////////////////////////////////

      // ******************
      // COUNTING TOTAL ACTIVE ENERGY
      // ---- ACTIVE ENERGY (sum kcal) ----
      double activeEnergyKcal = 0;
      final energyPoints = byType[HealthDataType.ACTIVE_ENERGY_BURNED];
      if (energyPoints != null) {
        activeEnergyKcal = energyPoints.map(_valueToDouble).fold<double>(0, (sum, v) => sum + v);
      }

      healthController.totalActiveEnergyKcal.value = activeEnergyKcal;

      // //////////////////////////////////

      // ******************
      // COUNTING TOTAL Sleep  minutes
      // ---- SLEEP (sum minutes) ----
      int sleepMinutes = 0;
      final sleepPoints = byType[HealthDataType.SLEEP_ASLEEP];
      if (sleepPoints != null) {
        sleepMinutes = sleepPoints.map(_valueToDouble).fold<int>(0, (sum, v) => sum + v.round());
      }
      healthController.totalSleepMinutes.value = sleepMinutes;

      // //////////////////////////////////

      // ******************
      // COUNTING BLOOD OXYGEN
      // ---- BLOOD OXYGEN (latest %) ----
      double? latestBloodOxygen;
      final spo2Points = byType[HealthDataType.BLOOD_OXYGEN];
      if (spo2Points != null && spo2Points.isNotEmpty) {
        spo2Points.sort((a, b) => a.dateTo.compareTo(b.dateTo));
        latestBloodOxygen = _valueToDouble(spo2Points.last);
      }
      healthController.latestBloodOxygen.value = latestBloodOxygen ?? 0.0;

      // //////////////////////////////////

      // ******************
      // COUNTING WORKOUTS
      // ---- WORKOUTS (count) ----
      int workoutCount = 0;
      final workoutPoints = byType[HealthDataType.WORKOUT];
      if (workoutPoints != null) {
        workoutCount = workoutPoints.length;
      }

      healthController.workoutCount.value = workoutCount;

      debugPrint('The latest heart rate: ${healthController.latestHeartValue.value}');
      debugPrint('The latest Calories rate: ${healthController.totalActiveEnergyKcal.value}');
      debugPrint('The latest sleep rate: ${healthController.totalSleepMinutes.value}');
      debugPrint('The latest Steps rate: ${healthController.totalSteps.value}');
      debugPrint('The latest heart rate: ${healthController.latestHeartValue.value}');

      return HealthSummary(
        avgHeartRate: healthController.latestHeartValue.value,
        totalSteps: totalSteps,
        distanceMeters: distanceMeters,
        activeEnergyKcal: activeEnergyKcal,
        sleepMinutes: sleepMinutes,
        latestBloodOxygen: latestBloodOxygen,
        workoutCount: workoutCount,
      );
    } catch (e, s) {
      log('HEALTH: fetchTodaySummary error: $e\n$s');
      return null;
    }
  }

  double _valueToDouble(HealthDataPoint point) {
    final value = point.value;

    if (value is NumericHealthValue) {
      return value.numericValue.toDouble();
    }

    if (value is WorkoutHealthValue) {
      final summary = point.workoutSummary;
      if (summary != null) {
        if (summary.totalEnergyBurned != 0) {
          return summary.totalEnergyBurned.toDouble();
        }
        if (summary.totalDistance != 0) {
          return summary.totalDistance.toDouble();
        }
        if (summary.totalSteps != 0) {
          return summary.totalSteps.toDouble();
        }
      }
      return 1.0;
    }

    log('HEALTH: Unsupported HealthValue for ${point.type}: $value');
    return 0.0;
  }
}
