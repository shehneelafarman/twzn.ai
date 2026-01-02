import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/widgets/bullet_points.dart';

class DetailedInsightsBottomSheet extends StatelessWidget {
  DetailedInsightsBottomSheet({super.key});

  final ThemeController themeController = Get.find();

  /// Call this function to show the bottom sheet
  static void show() {
    Get.bottomSheet(
      DetailedInsightsBottomSheet(),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;

    return Container(
      height: screenHeight * 0.85,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: themeController.surface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // drag handle
          Center(
            child: Container(
              width: 50.w,
              height: 5.h,
              decoration: BoxDecoration(
                color: Colors.grey[400],
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              Text(
                "Medication Insights",
                style: AppTextStyles.title.copyWith(
                  color: themeController.text,
                ),
              ),
              Spacer(),
              IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: Icon(Icons.close),
              ),
            ],
          ),

          SizedBox(height: 24.h),

          // Key Insights points
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.lightbulb, color: themeController.primary),
                  SizedBox(width: 5.w),
                  Text(
                    "Key Insights",
                    style: AppTextStyles.bodySemibold.copyWith(
                      color: themeController.text,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.h),

              // Bullet points
              BulletPoints(
                text: "Mood has improved by 12% since starting medication",
              ),
              BulletPoints(text: "Resting heart rate has decreased by 4 bpm"),
              BulletPoints(text: "Consistent weight loss: 0.8kg per week"),
            ],
          ),

          SizedBox(height: 24.h),

          // Recommendation points
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.description, color: themeController.primary),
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
              BulletPoints(
                text:
                    "Consider taking medication in the evening to sleep through side effect",
              ),
              BulletPoints(text: "Stay well-hydrated throughout the day"),
              BulletPoints(
                text: "Maintain regular meal times to stabilize blood sugar",
              ),
              BulletPoints(text: "Track side effects to identify patterns"),
            ],
          ),
        ],
      ),
    );
  }
}
