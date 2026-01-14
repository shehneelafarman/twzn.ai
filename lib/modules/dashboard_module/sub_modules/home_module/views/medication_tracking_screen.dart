import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/models/active_prescription_model.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/services/prescription_active_service.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/views/detailed_insights_bottom_sheet.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/widgets/treatment_progress_card.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/models/prescription_tracking_Model.dart';

class MedicationTrackingScreen extends StatelessWidget {
  MedicationTrackingScreen({super.key});

  final ThemeController themeController = Get.find();
  final PrescriptionActiveService activeService = PrescriptionActiveService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: themeController.background,

      // App bar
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

      // body section
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Medication Tracking',
                    style: AppTextStyles.title.copyWith(
                      color: themeController.text,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    'Monitor dosage and side effects',
                    style: AppTextStyles.body.copyWith(
                      color: themeController.textSecondary,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 10.h),

              // Mediaction cards
              StreamBuilder<List<ActivePrescriptionModel>>(
                stream: activeService.fetchActivePrescriptions(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return Center(child: CircularProgressIndicator());
                  }

                  final prescriptions = snapshot.data!;

                  if (prescriptions.isEmpty) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 20.h),
                      child: Text(
                        "No active medications",
                        style: AppTextStyles.body.copyWith(
                          color: themeController.textSecondary,
                        ),
                      ),
                    );
                  }

                  return Column(
                    children: prescriptions.map((med) {
                      return Container(
                        margin: EdgeInsets.only(bottom: 16.h),
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(
                          vertical: 25.h,
                          horizontal: 12.w,
                        ),
                        decoration: BoxDecoration(
                          color: themeController.surface,
                          borderRadius: BorderRadius.circular(16.r),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 6.r,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 🔹 Header row
                            Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      med.medicationName,
                                      style: AppTextStyles.bodySemibold
                                          .copyWith(
                                            color: themeController.text,
                                          ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      med.dosage,
                                      style: AppTextStyles.caption.copyWith(
                                        color: themeController.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                                Spacer(),
                                Container(
                                  alignment: Alignment.center,
                                  height: 35.h,
                                  width: 50.w,
                                  decoration: BoxDecoration(
                                    color: AppColors.warning,
                                    borderRadius: BorderRadius.circular(14.r),
                                  ),
                                  child: Text(
                                    "${med.progressPercentage}%",
                                    style: AppTextStyles.body.copyWith(
                                      color: AppColors.lightSurface,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 16.h),

                            // 🔹 Buttons
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () {
                                      _showNotesDialog(
                                        med.medicationName,
                                        med.additionalNotes,
                                        themeController,
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.lightPrimary,
                                      padding: EdgeInsets.symmetric(
                                        vertical: 14.h,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          12.r,
                                        ),
                                      ),
                                    ),
                                    child: Text(
                                      "Log Dose",
                                      style: AppTextStyles.bodySemibold
                                          .copyWith(color: AppColors.darkText),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 16.w),
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () {},
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.warning,
                                      padding: EdgeInsets.symmetric(
                                        vertical: 14.h,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          12.r,
                                        ),
                                      ),
                                    ),
                                    child: Text(
                                      "Log Side Effect",
                                      style: AppTextStyles.bodySemibold
                                          .copyWith(color: AppColors.darkText),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  );
                },
              ),

              SizedBox(height: 24.h),

              // Treatment Progress
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 25.h, horizontal: 12.w),
                decoration: BoxDecoration(
                  color: themeController.surface,
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6.r,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Treatment Progress",
                      style: AppTextStyles.bodySemibold.copyWith(
                        color: themeController.text,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      children: [
                        Expanded(
                          child: TreatmentProgressCard(
                            data: "-5.2kg",
                            caption: "Weight Loss",
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: TreatmentProgressCard(
                            data: "-20",
                            caption: "Blood Glucose",
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      children: [
                        Expanded(
                          child: TreatmentProgressCard(
                            data: "95%",
                            caption: "Adherence",
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: TreatmentProgressCard(
                            data: "0",
                            caption: "Side Effects",
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          DetailedInsightsBottomSheet.show();
                        },
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(
                            color: AppColors.lightPrimary,
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          backgroundColor: Colors.transparent,
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                        ),
                        child: Text(
                          "View Detailed Insights",
                          style: AppTextStyles.bodySemibold.copyWith(
                            color: AppColors.lightPrimary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 24.h),

              // Recent Doses
              Text(
                "Recent Doses",
                style: AppTextStyles.bodySemibold.copyWith(
                  color: themeController.text,
                ),
              ),
              SizedBox(height: 12.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 25.h, horizontal: 12.w),
                decoration: BoxDecoration(
                  color: themeController.surface,
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6.r,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: StreamBuilder<List<Map<String, dynamic>>>(
                  stream: FirebaseFirestore.instance
                      .collection('users')
                      .doc(FirebaseAuth.instance.currentUser!.uid)
                      .collection('prescription_tracking')
                      .snapshots()
                      .map((snapshot) {
                        final now = DateTime.now();
                        final meds = <Map<String, dynamic>>[];

                        // Last 3 days excluding today
                        final last3Days = List.generate(3, (i) {
                          final d = now.subtract(Duration(days: i + 1));
                          return "${d.year.toString().padLeft(4, '0')}-"
                              "${d.month.toString().padLeft(2, '0')}-"
                              "${d.day.toString().padLeft(2, '0')}";
                        });

                        for (var doc in snapshot.docs) {
                          if (!last3Days.contains(doc.id)) continue;
                          final data = doc.data();
                          final medications = Map<String, dynamic>.from(
                            data['medications'] ?? {},
                          );

                          medications.forEach((key, value) {
                            final med = PrescriptionTrackingModel.fromMap(
                              Map<String, dynamic>.from(value),
                            );
                            meds.add({
                              'medicationName': med.medicationName,
                              'date': doc.id,
                              'lastTakenTime': formatTo12Hour(
                                med.lastTakenTime ?? '',
                              ),
                              'status': med.status, // 👈 include status
                            });
                          });
                        }

                        // Sort by date descending
                        meds.sort((a, b) {
                          final combinedA = DateTime.parse(
                            "${a['date']} 00:00:00",
                          );
                          final combinedB = DateTime.parse(
                            "${b['date']} 00:00:00",
                          );
                          return combinedB.compareTo(combinedA);
                        });

                        return meds;
                      }),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return Center(child: CircularProgressIndicator());
                    }

                    final meds = snapshot.data!;
                    if (meds.isEmpty) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        child: Text(
                          "No recent doses",
                          style: AppTextStyles.body.copyWith(
                            color: themeController.textSecondary,
                          ),
                        ),
                      );
                    }

                    return Column(
                      children: meds.map((medRaw) {
                        final med = medRaw;
                        final date =
                            DateTime.tryParse(med['date'] ?? '') ??
                            DateTime.now();
                        final timeStr = med['lastTakenTime'] ?? '';
                        final status = med['status'] ?? 'not taken';

                        return Container(
                          width: double.infinity,
                          margin: EdgeInsets.only(bottom: 12.h),
                          padding: EdgeInsets.symmetric(
                            vertical: 16.h,
                            horizontal: 12.w,
                          ),
                          decoration: BoxDecoration(
                            color: status == 'taken'
                                ? Colors.green.shade50
                                : Colors.red.shade50,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(
                              color: status == 'taken'
                                  ? Colors.green
                                  : Colors.red,
                              width: 1.2,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Medication name + date
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    med['medicationName'] ?? '',
                                    style: AppTextStyles.bodySemibold.copyWith(
                                      color: themeController.text,
                                    ),
                                  ),
                                  SizedBox(height: 4.h),
                                  Text(
                                    "${date.day}/${date.month}/${date.year}",
                                    style: AppTextStyles.caption.copyWith(
                                      color: themeController.textSecondary,
                                    ),
                                  ),
                                ],
                              ),

                              // Status badge
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    status == 'taken'
                                        ? 'Taken'
                                        : 'Not Taken', // ✅ change text here

                                    style: AppTextStyles.caption.copyWith(
                                      // color: Colors.white,
                                      color: status == 'taken'
                                          ? Colors.green
                                          : Colors.red,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    "$timeStr",
                                    style: AppTextStyles.caption.copyWith(
                                      color: themeController.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    );
                  },
                ),
              ),
              SizedBox(height: 80.h),
            ],
          ),
        ),
      ),
    );
  }

  String formatTo12Hour(String time24) {
    if (time24.isEmpty) return '';
    try {
      final parts = time24.split(':');
      int hour = int.parse(parts[0]);
      final minute = parts[1];
      final period = hour >= 12 ? 'PM' : 'AM';
      hour = hour % 12 == 0 ? 12 : hour % 12;
      return '$hour:$minute $period';
    } catch (e) {
      return time24; // fallback
    }
  }

  void _showNotesDialog(
    String medicationName,
    String notes,
    ThemeController themeController,
  ) {
    Get.dialog(
      AlertDialog(
        backgroundColor: themeController.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        title: Text(
          medicationName,
          style: AppTextStyles.subtitle.copyWith(
            color: themeController.text,
          ),
        ),
        content: Text(
          notes.isNotEmpty ? notes : "No additional notes",
          style: AppTextStyles.body.copyWith(
            color: themeController.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              "Close",
              style: TextStyle(color: themeController.primary),
            ),
          ),
        ],
      ),
    );
  }
}
