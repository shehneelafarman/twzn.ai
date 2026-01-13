import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/dashboard_controller.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/auth_module/controllers/auth_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/views/ai_fitness_coach_screen.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/views/medication_tracking_screen.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/views/mood_tracker_screen.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/views/nutrition_screen.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/widgets/quick_actions_cards.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/models/prescription_tracking_Model.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/services/prescription_tracking_service.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final ThemeController themeController = Get.find();
  // final ReportController reportController = Get.find();
  final AuthController authCtrl = Get.find();
  final DashboardController dashboardCtrl = Get.find<DashboardController>();
  final PrescriptionTrackingService trackingService =
      PrescriptionTrackingService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: themeController.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title & Subtitle
                      Text(
                        'Good Morning',
                        style: AppTextStyles.body.copyWith(
                          color: themeController.textSecondary,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        'Your Health Companion',
                        style: AppTextStyles.subtitle.copyWith(
                          color: themeController.text,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      dashboardCtrl.currentIndex.value = 4;
                    },
                    child: Obx(
                      () => CircleAvatar(
                        radius: 28.r,
                        backgroundColor: AppColors.lightPrimary,
                        child: Text(
                          // reactive first letter of username
                          authCtrl.userModel.value?.firstName.isNotEmpty == true
                              ? authCtrl.userModel.value!.firstName[0]
                                    .toUpperCase()
                              : 'U',
                          style: TextStyle(
                            color: AppColors.darkText,
                            fontSize: 24.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),

              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                decoration: BoxDecoration(
                  color: AppColors.lightPrimary,
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 12,
                      spreadRadius: 2,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.favorite,
                          color: AppColors.darkText,
                          size: 40.sp,
                        ),
                        Spacer(),
                        ElevatedButton(
                          onPressed: () {
                            Get.to(() => MedicationTrackingScreen());
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                AppColors.darkPrimary, // button color
                            foregroundColor: Colors.white, // text color
                            minimumSize: Size(100.w, 40.h), // width & height
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30.r),
                            ),
                          ),
                          child: Text(
                            "GOOD",
                            style: AppTextStyles.caption.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          "72",
                          style: AppTextStyles.title.copyWith(
                            color: AppColors.darkText,
                          ),
                        ),
                        Text(
                          "%",
                          style: AppTextStyles.bodySemibold.copyWith(
                            color: AppColors.darkText,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      "Recovery",
                      style: AppTextStyles.bodySemibold.copyWith(
                        color: AppColors.darkText,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      "Ready for moderate activity",
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.darkText,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),

              // Quick Actions Title
              Text(
                "Quick Actions",
                style: AppTextStyles.subtitle.copyWith(
                  color: themeController.text,
                ),
              ),

              SizedBox(height: 12.h),

              // Quick Actions Cards
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12.h,
                crossAxisSpacing: 12.w,
                // childAspectRatio: 1.4,
                children: [
                  QuickActionsCards(
                    emoji: FontAwesomeIcons.capsules,
                    title: "Log Dose",
                    onTap: () {},
                  ),
                  QuickActionsCards(
                    emoji: FontAwesomeIcons.appleWhole,
                    title: "Add Meal",
                    onTap: () {
                      Get.to(() => NutritionScreen());
                    },
                  ),
                  QuickActionsCards(
                    emoji: Icons.fitness_center,
                    title: "Workout",
                    onTap: () {
                      Get.to(() => AiFitnessCoachScreen());
                    },
                  ),
                  QuickActionsCards(
                    emoji: Icons.mood,
                    title: "Mood",
                    onTap: () {
                      Get.to(() => MoodTrackerScreen());
                    },
                  ),
                ],
              ),

              SizedBox(height: 24.h),

              // Today's Progress
              // Today's Progress
              Text(
                "Today's Progress",
                style: AppTextStyles.subtitle.copyWith(
                  color: themeController.text,
                ),
              ),
              SizedBox(height: 12.h),

              // Main Medication Container
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: themeController.surface,
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 12,
                      spreadRadius: 2,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          height: 55.h,
                          width: 55.w,
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 196, 215, 236),
                            borderRadius: BorderRadius.circular(30.r),
                          ),
                          child: Icon(
                            FontAwesomeIcons.capsules,
                            size: 28.sp,
                            color: AppColors.lightPrimary,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Text(
                          "Medications",
                          style: AppTextStyles.bodySemibold.copyWith(
                            color: themeController.text,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),

                    // Medication Cards List
                    StreamBuilder<List<PrescriptionTrackingModel>>(
                      stream: trackingService.fetchTodayMedications(),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData || snapshot.data!.isEmpty) {
                          return Center(
                            child: Text(
                              "No medications taken yet",
                              style: AppTextStyles.body.copyWith(
                                color: themeController.textSecondary,
                              ),
                            ),
                          );
                        }

                        final meds = snapshot.data!;

                        return Column(
                          children: meds.map((med) {
                            final isTaken = med.status == 'taken';
                            return Container(
                              margin: EdgeInsets.only(bottom: 12.h),
                              padding: EdgeInsets.all(16.w),
                              decoration: BoxDecoration(
                                color: themeController.background,
                                borderRadius: BorderRadius.circular(16.r),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 8,
                                    spreadRadius: 16,
                                    offset: Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    height: 40.h,
                                    width: 40.w,
                                    decoration: BoxDecoration(
                                      color: isTaken
                                          ? AppColors.success.withOpacity(0.2)
                                          : Colors.grey.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(12.r),
                                    ),
                                    child: Icon(
                                      FontAwesomeIcons.pills,
                                      size: 20.sp,
                                      color: isTaken
                                          ? AppColors.success
                                          : Colors.grey,
                                    ),
                                  ),
                                  SizedBox(width: 12.w),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Row for medication name and time on opposite sides
                                      Text(
                                        med.medicationName,
                                        style: AppTextStyles.bodySemibold
                                            .copyWith(
                                              color: themeController.text,
                                            ),
                                      ),

                                      SizedBox(height: 4.h),

                                      // Row for status (tick + time + Taken or Not taken yet)
                                      Row(
                                        children: [
                                          if (isTaken) ...[
                                            Icon(
                                              Icons.check_circle,
                                              size: 16.sp,
                                              color: AppColors.success,
                                            ),
                                            SizedBox(width: 6.w),
                                            Text(
                                              "Taken",
                                              style: AppTextStyles.caption
                                                  .copyWith(
                                                    color: AppColors.success,
                                                  ),
                                            ),
                                            Text(" • "),
                                            // Display lastTakenTime in 12-hour format on the right
                                            Text(
                                              med.lastTakenTime!.isNotEmpty
                                                  ? trackingService
                                                        .formatTo12Hour(
                                                          med.lastTakenTime!,
                                                        )
                                                  : '',
                                              style: AppTextStyles.caption.copyWith(
                                                color: Colors
                                                    .grey, // grey color for time
                                              ),
                                            ),
                                          ] else
                                            Text(
                                              "Not taken yet",
                                              style: AppTextStyles.caption
                                                  .copyWith(
                                                    color: themeController
                                                        .textSecondary,
                                                  ),
                                            ),
                                        ],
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
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
