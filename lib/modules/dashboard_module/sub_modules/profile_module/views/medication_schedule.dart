import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/models/prescription_tracking_Model.dart';
import '../services/prescription_tracking_service.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';

class MedicationSchedule extends StatelessWidget {
  MedicationSchedule({super.key});
  final ThemeController themeController = Get.find();
  final PrescriptionTrackingService trackingService =
      PrescriptionTrackingService();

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
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Today's Medications title moved here
            Text(
              "Today's Medications",
              style: AppTextStyles.title.copyWith(color: themeController.text),
            ),
            SizedBox(height: 16.h),

            // The rest stays exactly the same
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
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Medication info
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      med.medicationName,
                                      style: AppTextStyles.subtitle.copyWith(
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

                              // Checkbox with status text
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
                                      await trackingService.toggleStatus(med);
                                    },
                                    activeColor: AppColors.darkPrimary,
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
