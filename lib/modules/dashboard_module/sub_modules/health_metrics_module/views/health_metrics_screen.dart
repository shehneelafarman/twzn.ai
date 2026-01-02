import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/health_metrics_module/widgets/face_measurement_button.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/health_metrics_module/widgets/health_cards.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/reports_module/controllers/report_controller.dart';

class HealthMetricsScreen extends StatelessWidget {
  HealthMetricsScreen({super.key});

  final ThemeController themeController = Get.find();
  final ReportController reportController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: themeController.background,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(100.h), // taller AppBar for subtitle
        child: AppBar(
          backgroundColor: themeController.background,
          automaticallyImplyLeading: false,
          elevation: 0,
          toolbarHeight: 100.h, // ensures content has enough vertical space
          titleSpacing: 16.w,
          title: Padding(
            padding: EdgeInsets.only(top: 16.h, bottom: 8.h), // breathing space
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Health Metrics',
                  style: AppTextStyles.title.copyWith(
                    color: themeController.text,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'Track your progress over time',
                  style: AppTextStyles.body.copyWith(
                    color: themeController.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: HealthCards(
                      title: "Weight",
                      data: "75.2 kg",
                      subText: "-2.3 kg",
                      color: AppColors.success,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: HealthCards(
                      title: "BMI",
                      data: "24.8",
                      subText: "-0.8",
                      color: AppColors.success,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  Expanded(
                    child: HealthCards(
                      title: "Blood Glucose",
                      data: "95 mg/dl",
                      subText: "+5 mg/dl",
                      color: AppColors.warning,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: HealthCards(
                      title: "Blood Pressure",
                      data: "120/80",
                      subText: "Normal",
                      color: AppColors.darkTextSecondary,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  Expanded(
                    child: HealthCards(
                      title: "HbA1c",
                      data: "5.6%",
                      subText: "-0.3%",
                      color: AppColors.success,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: HealthCards(
                      title: "Waist",
                      data: "88cm",
                      subText: "-4 cm",
                      color: AppColors.success,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 24.h),
              // Buttons
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    backgroundColor: AppColors.lightPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text(
                    "Sync with Apple Health",
                    style: AppTextStyles.bodySemibold.copyWith(
                      color: AppColors.darkText,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              FaceMeasurementButton(),
            ],
          ),
        ),
      ),
    );
  }
}
