import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/controllers/medication_reminder_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/models/prescription_tracking_Model.dart';
import '../services/prescription_tracking_service.dart';

class MedicationSchedule extends StatelessWidget {
  MedicationSchedule({super.key});

  final ThemeController themeController = Get.find();
  final PrescriptionTrackingService trackingService =
      PrescriptionTrackingService();
  final MedicationReminderController reminderController = Get.put(
    MedicationReminderController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: themeController.background,
      appBar: AppBar(
        backgroundColor: themeController.background,
        automaticallyImplyLeading: false,
        toolbarHeight: 100.h,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 10.h),
            TextButton(
              onPressed: () => Get.back(),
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
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Medication Schedule",
              style: AppTextStyles.title.copyWith(color: themeController.text),
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: StreamBuilder<List<PrescriptionTrackingModel>>(
                stream: trackingService.fetchTodayMedications(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return Center(
                      child: Text(
                        'No medications for today',
                        style: AppTextStyles.body.copyWith(
                          color: themeController.textSecondary,
                        ),
                      ),
                    );
                  }

                  final meds = snapshot.data!;

                  return ListView.builder(
                    itemCount: meds.length,
                    itemBuilder: (context, index) {
                      final med = meds[index];

                      return Card(
                        color: themeController.surface,
                        margin: EdgeInsets.symmetric(vertical: 8.h),
                        child: Padding(
                          padding: EdgeInsets.all(12.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Medication info + status
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          med.medicationName,
                                          style: AppTextStyles.subtitle
                                              .copyWith(
                                                color: AppColors.darkPrimary,
                                              ),
                                        ),
                                        SizedBox(height: 4.h),
                                        Text(
                                          'Doctor: ${med.doctorName}',
                                          style: AppTextStyles.body.copyWith(
                                            color: themeController.text,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        med.status == 'taken'
                                            ? 'Taken'
                                            : 'Not Taken',
                                        style: AppTextStyles.body.copyWith(
                                          color: med.status == 'taken'
                                              ? AppColors.success
                                              : Colors.grey,
                                        ),
                                      ),
                                      SizedBox(width: 4.w),
                                      Checkbox(
                                        value: med.status == 'taken',
                                        onChanged: (val) async {
                                          await trackingService.toggleStatus(
                                            med,
                                          );
                                        },
                                        activeColor: AppColors.darkPrimary,
                                      ),
                                    ],
                                  ),
                                ],
                              ),

                              SizedBox(height: 8.h),

                              // --- Reminder Section ---
                              Row(
                                children: [
                                  Icon(
                                    Icons.alarm,
                                    size: 16,
                                    color: themeController.primary,
                                  ),
                                  SizedBox(width: 6.w),
                                  GestureDetector(
                                    // Icon and time picker
                                    onTap: () async {
                                      final initialTime = trackingService
                                          .parseTime(
                                            med.reminderTime ??
                                                med.createdTime ??
                                                '08:00',
                                          );

                                      final TimeOfDay?
                                      pickedTime = await showTimePicker(
                                        context: context,
                                        initialTime: initialTime,
                                        builder: (context, child) {
                                          return MediaQuery(
                                            data: MediaQuery.of(context)
                                                .copyWith(
                                                  // Avoid AM/PM confusion; store reminderTime in 24h ("HH:mm")
                                                  alwaysUse24HourFormat: true,
                                                ),
                                            child: Theme(
                                              data: Theme.of(context).copyWith(
                                                timePickerTheme: TimePickerThemeData(
                                                  backgroundColor: AppColors
                                                      .darkTextSecondary,

                                                  // Selected hour/minute circle
                                                  hourMinuteColor: AppColors
                                                      .lightPrimary
                                                      .withOpacity(0.6),
                                                  dayPeriodColor: AppColors
                                                      .lightPrimary
                                                      .withOpacity(0.6),

                                                  // Hour & Minute text
                                                  hourMinuteTextColor: AppColors
                                                      .darkText, // unselected
                                                  hourMinuteTextStyle:
                                                      TextStyle(
                                                        color: themeController
                                                            .text, // selected
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 20.sp,
                                                      ),

                                                  // AM / PM
                                                  dayPeriodTextColor:
                                                      AppColors.darkText,
                                                  dayPeriodTextStyle: TextStyle(
                                                    color: AppColors.darkText,
                                                    fontWeight: FontWeight.bold,
                                                  ),

                                                  // "Select time" / "Enter time"
                                                  helpTextStyle: TextStyle(
                                                    color: AppColors.lightText,
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w600,
                                                  ),

                                                  // Clock hand & dial
                                                  dialHandColor:
                                                      AppColors.lightPrimary,
                                                  dialBackgroundColor: AppColors
                                                      .lightTextSecondary
                                                      .withOpacity(0.4),
                                                  entryModeIconColor:
                                                      AppColors.lightPrimary,

                                                  // Circle shape
                                                  hourMinuteShape:
                                                      RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              8,
                                                            ),
                                                      ),
                                                ),

                                                // OK / CANCEL buttons
                                                textButtonTheme:
                                                    TextButtonThemeData(
                                                      style: TextButton.styleFrom(
                                                        foregroundColor:
                                                            AppColors
                                                                .lightPrimary,
                                                        textStyle:
                                                            const TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                      ),
                                                    ),
                                              ),
                                              child: child!,
                                            ),
                                          );
                                        },
                                      );

                                      if (pickedTime != null) {
                                        await trackingService
                                            .updateReminderTime(
                                              med,
                                              pickedTime,
                                            );
                                      }
                                    },
                                    child: Row(
                                      children: [
                                        Text(
                                          med.reminderTime != null &&
                                                  med.reminderTime!.isNotEmpty
                                              ? trackingService
                                                    .formatTimeTo12Hour(
                                                      med.reminderTime!,
                                                    )
                                              : trackingService
                                                    .formatTimeTo12Hour(
                                                      med.createdTime ??
                                                          '08:00',
                                                    ),
                                          style: AppTextStyles.body.copyWith(
                                            color:
                                                themeController.textSecondary,
                                          ),
                                        ),

                                        SizedBox(width: 6.w),
                                        Icon(
                                          Icons.edit,
                                          size: 16,
                                          color: AppColors.darkPrimary,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
