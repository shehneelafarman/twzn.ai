import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/widgets/add_meal_dialog.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/widgets/water_intake_card.dart';
import '../widgets/progress_ring_widget.dart';
import '../widgets/meal_tile_widget.dart';
import '../controllers/home_nutrition_controller.dart';

class NutritionScreen extends StatelessWidget {
  NutritionScreen({super.key});

  final ThemeController themeController = Get.find();
  final HomeNutritionController nutritionController = Get.put(
    HomeNutritionController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: themeController.background,
      appBar: AppBar(
        backgroundColor: themeController.background,
        automaticallyImplyLeading: false,
        toolbarHeight: 100.h,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 10.h),
            TextButton(
              onPressed: () => Get.back(),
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
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
              Obx(() {
                final n = nutritionController.nutrition.value;
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ProgressRingWidget(
                      title: "calories",
                      value: n?.caloriesConsumed.toString() ?? "0",
                      total: "/ ${n?.totalCalories ?? 2000}",
                      percent: n != null
                          ? n.caloriesConsumed / n.totalCalories
                          : 0,
                    ),
                    SizedBox(width: 12.w),
                    ProgressRingWidget(
                      title: "protein",
                      value: n?.proteinConsumed.toString() ?? "0",
                      total: "/ ${n?.totalProtein ?? 2000}g",
                      percent: n != null
                          ? n.proteinConsumed / n.totalProtein
                          : 0,
                    ),
                  ],
                );
              }),

              SizedBox(height: 50.h),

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
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) => AddMealDialog(
                        onAddMeal: (meal) => nutritionController.addMeal(meal),
                      ),
                    );
                  },
                  child: Text(
                    "+ Add Meal",
                    style: AppTextStyles.bodySemibold.copyWith(
                      color: AppColors.darkText,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 24.h),
              Text(
                "Today's Meals",
                style: AppTextStyles.subtitle.copyWith(
                  color: themeController.text,
                ),
              ),
              SizedBox(height: 12.h),

              Obx(() {
                final meals = nutritionController.nutrition.value?.meals ?? [];
                if (meals.isEmpty) {
                  return Text(
                    "No meals added yet",
                    style: AppTextStyles.body.copyWith(
                      color: themeController.textSecondary,
                    ),
                  );
                }
                return Column(
                  children: meals.map((meal) {
                    final time = meal.timestamp.toDate();

                    // Convert to 12-hour format
                    final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
                    final amPm = time.hour >= 12 ? 'PM' : 'AM';

                    final formattedTime =
                        "${hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')} $amPm";
                    return MealTileWidget(
                      title: meal.foodItem,
                      time: formattedTime,
                      calories: "${meal.calories} cal",
                      protein: "${meal.protein}g protein",
                    );
                  }).toList(),
                );
              }),

              SizedBox(height: 18.h),
              Text(
                "Water Intake",
                style: AppTextStyles.subtitle.copyWith(
                  color: themeController.text,
                ),
              ),
              SizedBox(height: 12.h),

              Obx(() {
                final n = nutritionController.nutrition.value;
                return WaterIntakeCard(
                  currentGlasses: n?.waterTaken ?? 0,
                  totalGlasses: n?.totalGlasses ?? 8,
                  onAdd: () => nutritionController.addWater(),
                );
              }),

              SizedBox(height: 50.h),
            ],
          ),
        ),
      ),
    );
  }
}
