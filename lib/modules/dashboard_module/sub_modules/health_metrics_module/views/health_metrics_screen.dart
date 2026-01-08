import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/health_metrics_module/widgets/face_measurement_button.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/health_metrics_module/widgets/health_cards.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/auth_module/controllers/auth_controller.dart';

class HealthMetricsScreen extends StatelessWidget {
  HealthMetricsScreen({super.key});

  final ThemeController themeController = Get.find();
  final AuthController authController = Get.find(); // Get user data

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: themeController.background,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(100.h),
        child: AppBar(
          backgroundColor: themeController.background,
          automaticallyImplyLeading: false,
          elevation: 0,
          toolbarHeight: 100.h,
          titleSpacing: 16.w,
          title: Padding(
            padding: EdgeInsets.only(top: 16.h, bottom: 8.h),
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
        child: Obx(
          () {
            final user = authController.userModel.value;

            // Fallbacks if user has not entered values yet
            final weight = user?.weight ?? 0.0; // in kg
            final heightCm = user?.height ?? 0.0; // in cm
            final waist = user?.waist ?? 0.0; // in cm

            // Convert height to meters
            final heightM = heightCm / 100;

            // Calculate BMI safely
            final bmi = (heightM > 0) ? (weight / (heightM * heightM)) : 0.0;
            final bmiStr = bmi.toStringAsFixed(1);

            return SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: HealthCards(
                          title: "Weight",
                          data: "$weight kg",
                          subText: "-2.3 kg", // you can update dynamically
                          color: AppColors.success,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: HealthCards(
                          title: "BMI",
                          data: "$bmiStr",
                          subText: "-0.8", // optional dynamic delta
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
                          data: "$waist cm",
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
                        backgroundColor: AppColors.darkPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      child: Text(
                        "Sync with Apple Health",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  FaceMeasurementButton(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
