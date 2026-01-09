import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/widgets/coach_progress_ring.dart';

class AiFitnessCoachScreen extends StatelessWidget {
  AiFitnessCoachScreen({super.key});
  final ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: themeController.background,
      // app bar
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
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                "AI Fitness Coach",
                style: AppTextStyles.title.copyWith(
                  color: themeController.text,
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                "Level 1 • 0 points",
                style: AppTextStyles.body.copyWith(
                  color: themeController.textSecondary,
                ),
              ),

              SizedBox(height: 50.h),

              // Progress Rings
              Row(
                children: [
                  Expanded(
                    child: Container(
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
                      child: CoachProgressRing(
                        title: "Recovery",
                        caption: "GREEN",
                        value: "75",
                        total: "%",
                        percent: 0.75,
                        color: AppColors.success,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Container(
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
                      child: CoachProgressRing(
                        title: "Today's Strain",
                        value: "0.0",
                        total: "/21",
                        percent: 0,
                        caption: "0 min active",
                        color: themeController.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 24.h),

              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 25.h),
                decoration: BoxDecoration(
                  color: themeController.surface,
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 12,
                      spreadRadius: 2.r,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "This Week",
                      style: AppTextStyles.bodySemibold.copyWith(
                        color: themeController.text,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Text(
                              "0",
                              style: AppTextStyles.subtitle.copyWith(
                                color: themeController.text,
                              ),
                            ),
                            Text(
                              "Workouts",
                              style: AppTextStyles.caption.copyWith(
                                color: themeController.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              "0",
                              style: AppTextStyles.subtitle.copyWith(
                                color: themeController.text,
                              ),
                            ),
                            Text(
                              "Minutes",
                              style: AppTextStyles.caption.copyWith(
                                color: themeController.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              "0",
                              style: AppTextStyles.subtitle.copyWith(
                                color: themeController.text,
                              ),
                            ),
                            Text(
                              "Calories",
                              style: AppTextStyles.caption.copyWith(
                                color: themeController.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              "0",
                              style: AppTextStyles.subtitle.copyWith(
                                color: themeController.text,
                              ),
                            ),
                            Text(
                              "Day Streak",
                              style: AppTextStyles.caption.copyWith(
                                color: themeController.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 12.h),

              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 25.h),
                decoration: BoxDecoration(
                  color: themeController.surface,
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 12,
                      spreadRadius: 2.r,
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
                          FontAwesomeIcons.robot,
                          color: AppColors.darkPrimary,
                          size: 24.sp,
                        ),
                        SizedBox(width: 10.w),
                        Text(
                          "Today's Workout",
                          style: AppTextStyles.bodySemibold.copyWith(
                            color: themeController.text,
                          ),
                        ),
                        Spacer(),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.darkPrimary,
                            minimumSize: Size(90.w, 40.h),
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 6.h,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16.r),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            "Moderate",
                            style: AppTextStyles.caption.copyWith(
                              color: AppColors.darkText,
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 12.h),
                    Text(
                      "Steady State Cardio",
                      style: AppTextStyles.bodySemibold.copyWith(
                        color: themeController.text,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      "Moderate intensity for endurance building",
                      style: AppTextStyles.caption.copyWith(
                        color: themeController.textSecondary,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Text(
                              "Duration",
                              style: AppTextStyles.caption.copyWith(
                                color: themeController.textSecondary,
                              ),
                            ),
                            Text(
                              "30 min",
                              style: AppTextStyles.bodySemibold.copyWith(
                                color: themeController.text,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              "Est. Calories",
                              style: AppTextStyles.caption.copyWith(
                                color: themeController.textSecondary,
                              ),
                            ),
                            Text(
                              "250",
                              style: AppTextStyles.bodySemibold.copyWith(
                                color: themeController.text,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              "Est. Strain",
                              style: AppTextStyles.caption.copyWith(
                                color: themeController.textSecondary,
                              ),
                            ),
                            Text(
                              "14.0",
                              style: AppTextStyles.bodySemibold.copyWith(
                                color: themeController.text,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Divider(
                      height: 30.h, //  vertical spacing
                      thickness: 1.h,
                      color: Colors.grey.withOpacity(0.4),
                    ),
                    Text(
                      "Why this workout?",
                      style: AppTextStyles.bodySemibold.copyWith(
                        color: themeController.text,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      "Based on your recovery score of 75% and recent strain levels, you're well-recovered and ready for a challenging workout. This cardio workout aligns woth your weight-loss goals and is appropriate for your beginner experience level.",
                      style: AppTextStyles.caption.copyWith(
                        color: themeController.textSecondary,
                      ),
                    ),
                    SizedBox(height: 50.h),
                    SizedBox(
                      width: double.infinity,
                      height: 55.h,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.darkPrimary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        child: Text(
                          "Start Workout",
                          style: AppTextStyles.bodySemibold.copyWith(
                            color: AppColors.darkText,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 60.h),
            ],
          ),
        ),
      ),
    );
  }
}
