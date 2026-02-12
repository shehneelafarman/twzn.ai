import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/route_manager.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/core/services/notification_service.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/controllers/notification_settings_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/widgets/icon_toggle_card.dart';

class NotificationsScreen extends StatelessWidget {
  NotificationsScreen({super.key});

  final ThemeController themeController = Get.find();
  final NotificationSettingsController settingsController =
      Get.find<NotificationSettingsController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: themeController.background,

      appBar: AppBar(
        backgroundColor: themeController.background,
        automaticallyImplyLeading: false,
        toolbarHeight: 100.h, // increase AppBar height
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 10.h),
            TextButton(
              onPressed: () {
                Get.back();
              },
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Row(
                children: [
                  Icon(Icons.arrow_back, color: themeController.primary),
                  SizedBox(width: 4.w),
                  Text(
                    'Back',
                    style: AppTextStyles.body.copyWith(
                      color: themeController.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      body: Padding(
        padding: EdgeInsets.only(right: 16.w, left: 16.w, bottom: 16.h, top: 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Notification Settings',
              style: AppTextStyles.title.copyWith(color: themeController.text),
            ),
            SizedBox(height: 24.h),
            // ✅ Medication Reminders Toggle
            Obx(
              () => IconToggleCard(
                icon: FontAwesomeIcons.capsules,
                title: 'Medication Reminders',
                subtitle: 'Get notified when it\'s time to take your medicine',
                isToggled: settingsController.medicationRemindersEnabled.value,
                onToggle: (value) {
                  settingsController.toggleMedicationReminders(value);
                },
              ),
            ),

            SizedBox(height: 5.h),
            IconToggleCard(
              icon: Icons.wb_sunny,
              title: 'Daily Check-in',
              subtitle: 'Morning reminder to log your symptoms and mood',
              isToggled: true,
              onToggle: (value) {},
            ),
            SizedBox(height: 5.h),
            IconToggleCard(
              icon: Icons.warning,
              title: 'Recovery Alerts',
              subtitle: 'Get notified when your recovery score is low',
              isToggled: true,
              onToggle: (value) {},
            ),
            SizedBox(height: 5.h),
            IconToggleCard(
              icon: Icons.fitness_center,
              title: 'Workout Reminders',
              subtitle: 'Reminders for schedule workouts',
              isToggled: true,
              onToggle: (value) {},
            ),
            SizedBox(height: 24.h),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  // Immediate (foreground) test
                  await NotificationService.showImmediateNotification(
                    id: DateTime.now().millisecondsSinceEpoch.remainder(
                      1000000,
                    ),
                    title: 'Test Notification',
                    body:
                        'If you see this, local notifications work on this device.',
                  );

                  // Scheduled (background) test in 10 seconds
                  await NotificationService.scheduleTestInSeconds(
                    id:
                        DateTime.now().millisecondsSinceEpoch.remainder(
                          1000000,
                        ) +
                        1,
                    title: 'Scheduled Test (10s)',
                    body: 'This should appear ~10 seconds after tapping.',
                    secondsFromNow: 10,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: themeController.surface,
                  foregroundColor: themeController.text,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  elevation: 2, // shadow
                ),
                child: Text(
                  "Send Test Notification",
                  textAlign: TextAlign.center, // ensure text is centered
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: 24.h),
            Center(),
            Text(
              textAlign: TextAlign.center,
              "Notifications help you stay on track with your GLP-1 therapy and health goals. You can customize these settings anytime.",
              style: AppTextStyles.caption.copyWith(
                color: themeController.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
