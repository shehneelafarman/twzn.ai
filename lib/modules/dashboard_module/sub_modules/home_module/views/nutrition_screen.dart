import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/widgets/water_intake_card.dart';
import '../widgets/progress_ring_widget.dart';
import '../widgets/meal_tile_widget.dart';

class NutritionScreen extends StatelessWidget {
  NutritionScreen({super.key});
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
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                "Nutrition",
                style: AppTextStyles.title.copyWith(
                  color: themeController.text,
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                "Track your daily intake",
                style: AppTextStyles.body.copyWith(
                  color: themeController.textSecondary,
                ),
              ),

              SizedBox(height: 50.h),

              // Progress Rings
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ProgressRingWidget(
                    title: "calories",
                    value: "1450",
                    total: "/ 2000",
                    percent: 0.72,
                  ),
                  SizedBox(width: 12.w),
                  ProgressRingWidget(
                    title: "protein",
                    value: "73",
                    total: "/ 80g",
                    percent: 0.91,
                  ),
                ],
              ),

              SizedBox(height: 50.h),

              // Add Meal Button
              SizedBox(
                width: double.infinity,
                height: 52.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.darkPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                  ),
                  onPressed: () {},
                  child: Text(
                    "+ Add Meal",
                    style: AppTextStyles.bodySemibold.copyWith(
                      color: AppColors.darkText,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 24.h),

              // Today's Meals Title
              Text(
                "Today's Meals",
                style: AppTextStyles.subtitle.copyWith(
                  color: themeController.text,
                ),
              ),

              SizedBox(height: 12.h),

              // Meals List (just Column, no ListView)
              Column(
                children: [
                  MealTileWidget(
                    title: "Oatmeal with berries",
                    time: "8:00 AM",
                    calories: "320 cal",
                    protein: "12g protein",
                  ),
                  MealTileWidget(
                    title: "Grilled chicken salad",
                    time: "12:30 PM",
                    calories: "450 cal",
                    protein: "35g protein",
                  ),
                  MealTileWidget(
                    title: "Greek yogurt",
                    time: "3:00 PM",
                    calories: "150 cal",
                    protein: "15g protein",
                  ),
                  MealTileWidget(
                    title: "Salmon with vegetables",
                    time: "7:00 PM",
                    calories: "530 cal",
                    protein: "42g protein",
                  ),
                ],
              ),

              SizedBox(height: 18.h),

              // Water Intake Title
              Text(
                "Water Intake",
                style: AppTextStyles.subtitle.copyWith(
                  color: themeController.text,
                ),
              ),

              SizedBox(height: 12.h),

              WaterIntakeCard(currentGlasses: 6, totalGlasses: 8),

              SizedBox(height: 50.h),
            ],
          ),
        ),
      ),
    );
  }
}
