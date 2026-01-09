import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/views/detailed_insights_bottom_sheet.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/widgets/treatment_progress_card.dart';

class MedicationTrackingScreen extends StatelessWidget {
  MedicationTrackingScreen({super.key});

  final ThemeController themeController = Get.find();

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
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Semaglutide(Ozempic)",
                              style: AppTextStyles.bodySemibold.copyWith(
                                color: themeController.text,
                              ),
                            ),
                            Text(
                              "0.5 mg • weekly",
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
                          width: 45.w,
                          decoration: BoxDecoration(
                            color: AppColors.warning,
                            borderRadius: BorderRadius.circular(14.r),
                          ),
                          child: Text(
                            "0%",
                            style: AppTextStyles.body.copyWith(
                              color: AppColors.lightSurface,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      "Type 2 diabetes management and weight loss",
                      style: AppTextStyles.caption.copyWith(
                        color: themeController.textSecondary,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween, // buttons at ends
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.lightPrimary,
                              padding: EdgeInsets.symmetric(vertical: 14.h),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                            ),
                            child: Text(
                              "Log Dose",
                              style: AppTextStyles.bodySemibold.copyWith(
                                color: AppColors.darkText,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.warning,
                              padding: EdgeInsets.symmetric(vertical: 14.h),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                            ),
                            child: Text(
                              "Log Side Effect",
                              style: AppTextStyles.bodySemibold.copyWith(
                                color: AppColors.darkText,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 24.h),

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
                        onPressed: () {DetailedInsightsBottomSheet.show();},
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
                      "Recent Doses",
                      style: AppTextStyles.bodySemibold.copyWith(
                        color: themeController.text,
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
