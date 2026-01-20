import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_rx/src/rx_workers/rx_workers.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get_storage/get_storage.dart';
import 'package:watchapp/core/services/notification_service.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/controllers/medication_reminder_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/models/prescription_tracking_Model.dart';

class NotificationSettingsController extends GetxController {
  final box = GetStorage();
  var medicationRemindersEnabled = true.obs;

  final MedicationReminderController reminderController = Get.find<MedicationReminderController>();

  @override
  void onInit() {
    super.onInit();

    // Load toggle state from storage
    medicationRemindersEnabled.value =
        box.read('medicationRemindersEnabled') ?? true;

    // React whenever todayMedications changes (including reminderTime updates)
    ever(reminderController.todayMedications, (_) {
      applyToggleState();
    });
  }

  /// Reschedule a single medication (used when a user changes time)
void rescheduleSingle(PrescriptionTrackingModel med) {
  if (med.reminderTime == null || med.reminderTime!.isEmpty) return;

  // Cancel previous notification
  NotificationService.cancel(med.medicationId.hashCode);

  // Schedule new notification
  reminderController.trackingService.scheduleMedicationReminder(med);
}


  void toggleMedicationReminders(bool value) {
    medicationRemindersEnabled.value = value;
    box.write('medicationRemindersEnabled', value);

    applyToggleState();
  }

  void applyToggleState() {
    if (medicationRemindersEnabled.value) {
      _rescheduleAll();
    } else {
      NotificationService.cancelAll();
    }
  }

  void _rescheduleAll() {
    for (var med in reminderController.todayMedications) {
      if (med.reminderTime == null || med.reminderTime!.isEmpty) continue;

      // Schedule notification (regardless of past/future)
      reminderController.trackingService.scheduleMedicationReminder(med);
    }
  }
}
