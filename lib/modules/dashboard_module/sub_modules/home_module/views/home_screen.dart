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

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final ThemeController themeController = Get.find();
  // final ReportController reportController = Get.find();
  final AuthController authCtrl = Get.find();
  final DashboardController dashboardCtrl = Get.find<DashboardController>();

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
                      dashboardCtrl.currentIndex.value = 2;
                    },
                    child: Obx(
                      () => CircleAvatar(
                        radius: 28.r,
                        backgroundColor: AppColors.lightPrimary,
                        child: Text(
                          // reactive first letter of username
                          authCtrl.userModel.value?.firstName.isNotEmpty == true
                              ? authCtrl.userModel.value!.firstName[0].toUpperCase()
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

              // Today's Progress Title
              Text(
                "Today's Progress",
                style: AppTextStyles.subtitle.copyWith(
                  color: themeController.text,
                ),
              ),

              SizedBox(height: 12.h),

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
                  mainAxisAlignment: MainAxisAlignment.center,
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
                        SizedBox(width: 10.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Medication",
                              style: AppTextStyles.bodySemibold.copyWith(
                                color: themeController.text,
                              ),
                            ),
                            Text(
                              "✔ Taken at 08:30 AM",
                              style: AppTextStyles.caption.copyWith(
                                color: themeController.text,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 25.h,
                      ),
                      decoration: BoxDecoration(
                        color: themeController.background,
                        borderRadius: BorderRadius.circular(16.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 12,
                            spreadRadius: 2,
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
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
