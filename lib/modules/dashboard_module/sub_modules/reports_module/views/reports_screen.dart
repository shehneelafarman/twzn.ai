import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/reports_module/controllers/report_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/reports_module/views/reports_charts_screen.dart';

class ReportsScreen extends StatelessWidget {
  ReportsScreen({super.key});

  final ThemeController themeController = Get.find();
  final ReportController reportController = Get.find();

  @override
  Widget build(BuildContext context) {
    int userValue = 39;

    return Scaffold(
      backgroundColor: themeController.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title & Subtitle
              Text(
                'Health Reports',
                style: AppTextStyles.title.copyWith(
                  color: themeController.text,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                'Comprehensive health insights',
                style: AppTextStyles.body.copyWith(
                  color: themeController.textSecondary,
                ),
              ),
              SizedBox(height: 16.h),

              // Tabs: Last 7 Days / Last 30 Days
              Row(
                children: [
                  Expanded(
                    child: Obx(() {
                      final isSelected =
                          reportController.selectedRange.value == "7";
                      return GestureDetector(
                        onTap: () => reportController.selectRange("7"),
                        child: Container(
                          height: 50.h,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? themeController.primary
                                : themeController.surface,
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Text(
                            "Last 7 Days",
                            style: AppTextStyles.bodySemibold.copyWith(
                              color: isSelected
                                  ? Colors.white
                                  : themeController.text,
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Obx(() {
                      final isSelected =
                          reportController.selectedRange.value == "30";
                      return GestureDetector(
                        onTap: () => reportController.selectRange("30"),
                        child: Container(
                          height: 50.h,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? themeController.primary
                                : themeController.surface,
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Text(
                            "Last 30 Days",
                            style: AppTextStyles.bodySemibold.copyWith(
                              color: isSelected
                                  ? Colors.white
                                  : themeController.text,
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),

              SizedBox(height: 12.h),

              // Generate Report Button
              SizedBox(
                width: double.infinity,
                height: 55.h,
                child: ElevatedButton(
                  onPressed: () {
                    reportController.generateReport();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: themeController.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  child: Text(
                    "Generate Report",
                    style: AppTextStyles.bodySemibold.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20.h),

              // Wrap all report content inside Obx
              Obx(() {
                if (!reportController.showReportContent.value) {
                  return SizedBox.shrink(); // Empty widget if report is not generated yet
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Display Score Section
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 25.h,
                      ),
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
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'Overall Health Score',
                            style: AppTextStyles.bodySemibold.copyWith(
                              color: themeController.text,
                            ),
                          ),
                          SizedBox(height: 5.h),
                          Text(
                            "$userValue",
                            style: AppTextStyles.title.copyWith(
                              fontWeight: FontWeight.bold,
                              color: reportController.getColorForValue(
                                userValue,
                              ),
                            ),
                          ),
                          SizedBox(height: 5.h),
                          Text(
                            'out of 100',
                            style: AppTextStyles.caption.copyWith(
                              color: themeController.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 20.h),

                    // Summary Section
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 25.h,
                      ),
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
                            "Summary",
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
                                    "Active Min",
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
                                    "-5.2kg",
                                    style: AppTextStyles.subtitle.copyWith(
                                      color: AppColors.success,
                                    ),
                                  ),
                                  Text(
                                    "Weight",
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

                    SizedBox(height: 20.h),

                    // Recovery Section
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 25.h,
                      ),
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
                          Text(
                            "Recovery",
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
                                    "Average",
                                    style: AppTextStyles.caption.copyWith(
                                      color: themeController.textSecondary,
                                    ),
                                  ),
                                  Text(
                                    "75%",
                                    style: AppTextStyles.bodySemibold.copyWith(
                                      color: AppColors.success,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Text(
                                    "HRV",
                                    style: AppTextStyles.caption.copyWith(
                                      color: themeController.textSecondary,
                                    ),
                                  ),
                                  Text(
                                    "65 ms",
                                    style: AppTextStyles.bodySemibold.copyWith(
                                      color: themeController.text,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Text(
                                    "RHR",
                                    style: AppTextStyles.caption.copyWith(
                                      color: themeController.textSecondary,
                                    ),
                                  ),
                                  Text(
                                    "62 bpm",
                                    style: AppTextStyles.bodySemibold.copyWith(
                                      color: themeController.text,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 16.h),
                          Container(
                            height: 10.h,
                            decoration: BoxDecoration(
                              color: AppColors.success,
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                          ),
                          SizedBox(height: 16.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    height: 13.h,
                                    width: 13.w,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: AppColors.success,
                                    ),
                                  ),
                                  SizedBox(width: 3.w),
                                  Text(
                                    "1 green days",
                                    style: AppTextStyles.caption.copyWith(
                                      color: themeController.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Container(
                                    height: 13.h,
                                    width: 13.w,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: AppColors.warning,
                                    ),
                                  ),
                                  SizedBox(width: 3.w),
                                  Text(
                                    "0 yellow",
                                    style: AppTextStyles.caption.copyWith(
                                      color: themeController.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Container(
                                    height: 13.h,
                                    width: 13.w,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: AppColors.error,
                                    ),
                                  ),
                                  SizedBox(width: 3.w),
                                  Text(
                                    "0 red",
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

                    SizedBox(height: 20.h),

                    // Strain Section
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 25.h,
                      ),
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
                          Text(
                            "Strain",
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
                                    "Average",
                                    style: AppTextStyles.caption.copyWith(
                                      color: themeController.textSecondary,
                                    ),
                                  ),
                                  Text(
                                    "0",
                                    style: AppTextStyles.subtitle.copyWith(
                                      color: themeController.text,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Text(
                                    "Total",
                                    style: AppTextStyles.caption.copyWith(
                                      color: themeController.textSecondary,
                                    ),
                                  ),
                                  Text(
                                    "0",
                                    style: AppTextStyles.subtitle.copyWith(
                                      color: themeController.text,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Text(
                                    "Optimal Days",
                                    style: AppTextStyles.caption.copyWith(
                                      color: themeController.textSecondary,
                                    ),
                                  ),
                                  Text(
                                    "0",
                                    style: AppTextStyles.subtitle.copyWith(
                                      color: themeController.text,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 20.h),

                    // Medication Section
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 25.h,
                      ),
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
                          Text(
                            "Medication",
                            style: AppTextStyles.bodySemibold.copyWith(
                              color: themeController.text,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Column(
                                children: [
                                  Text(
                                    "0%",
                                    style: AppTextStyles.title.copyWith(
                                      color: themeController.text,
                                    ),
                                  ),
                                  Text(
                                    "Adherence",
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
                                    style: AppTextStyles.title.copyWith(
                                      color: themeController.text,
                                    ),
                                  ),
                                  Text(
                                    "Side Effects",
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

                    SizedBox(height: 20.h),

                    // Trends & Analytics Section
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 25.h,
                      ),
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
                              Icon(
                                Icons.trending_up,
                                color: themeController.primary,
                              ),
                              SizedBox(width: 5.w),
                              Text(
                                "Trends & Analytics",
                                style: AppTextStyles.bodySemibold.copyWith(
                                  color: themeController.text,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16.h),
                          // Insert ReportsCharts here
                          ReportsCharts(),
                        ],
                      ),
                    ),

                    SizedBox(height: 20.h),

                    // AI-Powered Insights Section
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 25.h,
                      ),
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
                              Icon(
                                FontAwesomeIcons.robot,
                                color: themeController.primary,
                                size: 20.sp,
                              ),
                              SizedBox(width: 10.w),
                              Text(
                                "AI-Powered Insights",
                                style: AppTextStyles.bodySemibold.copyWith(
                                  color: themeController.text,
                                ),
                              ),
                              Spacer(), // pushes everything after it to the right
                              GestureDetector(
                                onTap: () {},
                                child: Text(
                                  "Refresh",
                                  style: AppTextStyles.caption.copyWith(
                                    color: themeController.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 40.h),
                          Text(
                            "Keep tracking your health dat to receive personalized insights and recommendations.",
                            style: AppTextStyles.caption.copyWith(
                              color: themeController.textSecondary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 20.h),
                        ],
                      ),
                    ),

                    SizedBox(height: 20.h),

                    // Recommendations Section
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 25.h,
                      ),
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
                              Icon(
                                Icons.description,
                                color: themeController.primary,
                              ),
                              SizedBox(width: 5.w),
                              Text(
                                "Recommendations",
                                style: AppTextStyles.bodySemibold.copyWith(
                                  color: themeController.text,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10.h),
                          // Bullet points
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    " • ",
                                    style: AppTextStyles.caption.copyWith(
                                      color: themeController.textSecondary,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      "Gradually increase workout intensity for better fitness gains",
                                      style: AppTextStyles.caption.copyWith(
                                        color: themeController.textSecondary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 5.h),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    " • ",
                                    style: AppTextStyles.caption.copyWith(
                                      color: themeController.textSecondary,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      "Set daily reminders to improve medication adherence",
                                      style: AppTextStyles.caption.copyWith(
                                        color: themeController.textSecondary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 70.h),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
