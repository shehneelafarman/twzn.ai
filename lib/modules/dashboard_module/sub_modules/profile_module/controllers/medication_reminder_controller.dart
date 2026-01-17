import 'dart:async';
import 'package:get/get.dart';
import 'package:watchapp/core/services/notification_service.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/controllers/notification_settings_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/models/prescription_tracking_Model.dart';
import '../services/prescription_tracking_service.dart';

class MedicationReminderController extends GetxController {
  final PrescriptionTrackingService trackingService =
      PrescriptionTrackingService();

  // Rx list of today's medications
  var todayMedications = <PrescriptionTrackingModel>[].obs;

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();

    // 1️⃣ Listen to today's medications
    trackingService.fetchTodayMedications().listen((meds) {
      todayMedications.value = meds;
    });

    // 2️⃣ Start periodic check every 30 seconds
    _timer = Timer.periodic(const Duration(seconds: 30), (_) {
      _checkReminders();
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

void _checkReminders() {
  final isEnabled = Get.find<NotificationSettingsController>()
      .medicationRemindersEnabled
      .value;

  if (!isEnabled) return;

  

  final now = DateTime.now();
  final nowStr =
      '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

  for (var med in todayMedications) {
    if (med.status == 'taken') continue;

    if (med.reminderTime == nowStr) {
      NotificationService.showImmediateNotification(
        id: med.medicationId.hashCode,
        title: 'Medication Reminder',
        body: 'It\'s time to take ${med.medicationName}.',
      );
    }
  }
}


  
}
