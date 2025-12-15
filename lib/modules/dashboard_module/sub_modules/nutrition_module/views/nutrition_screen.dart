import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/nutrition_module/widgets/add_food_button.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/nutrition_module/widgets/add_food_dialogue.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/nutrition_module/widgets/build_cards.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/nutrition_module/widgets/static_icon_container.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/nutrition_module/controllers/nutrition_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/nutrition_module/models/meal_entry.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/wellness_module/widgets/health_data_option.dart';
import 'package:watchapp/modules/health_module/controller/health_controller.dart';

class NutritionScreen extends StatelessWidget {
  final HealthController healthController = Get.find();
  final NutritionController nutritionController = Get.put(NutritionController());
  NutritionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double current = 68;
    double goal = nutritionController.proteinGoal;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Nutrition Hub',
            style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Protein Container
              Container(
                padding: EdgeInsets.all(14.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.07),
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "PROTEIN",
                      style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w400),
                    ),

                    SizedBox(height: 10.h),

                    // Progress bar
                    Obx(() {
                      final current = nutritionController.proteinToday.value;
                      final progress = (current / goal).clamp(0.0, 1.0);
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(20.r),
                        child: Container(
                          height: 45.h,
                          decoration: BoxDecoration(color: Colors.green.shade100),
                          child: Stack(
                            children: [
                              Positioned.fill(
                                child: LinearProgressIndicator(
                                  value: progress,
                                  minHeight: 45.h,
                                  backgroundColor: Colors.transparent,
                                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF7ED957)),
                                ),
                              ),
                              Positioned.fill(
                                child: Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "${current.toInt()}g / ${goal.toInt()}g",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                      Text(
                                        "${(progress * 100).toStringAsFixed(0)}%",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),

                    SizedBox(height: 8.h),

                    // Motivation text
                    Center(
                      child: Text(
                        "Keep going! 💪",
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF7ED957),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20.h),

              Column(
                children: [
                  Row(
                    children: [
                      StaticIconContainer.build(
                        icon: Icons.wb_sunny,
                        gradient: LinearGradient(
                          colors: [Colors.amber, Colors.orange],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        "BREAKFAST",
                        style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  AddFoodButton(
                    onTap: () {
                      Get.dialog(AddFoodDialog(), barrierDismissible: false);
                    },
                  ),
                ],
              ),

              SizedBox(height: 20.h),

              Column(
                children: [
                  Row(
                    children: [
                      StaticIconContainer.build(
                        icon: Icons.wb_sunny,
                        gradient: LinearGradient(
                          colors: [Colors.yellow.shade400, Colors.amber.shade500],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        "LUNCH",
                        style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  AddFoodButton(
                    onTap: () {
                      Get.dialog(AddFoodDialog(), barrierDismissible: false);
                    },
                  ),
                ],
              ),

              SizedBox(height: 20.h),

              Column(
                children: [
                  Row(
                    children: [
                      StaticIconContainer.build(
                        icon: Icons.nights_stay,
                        gradient: LinearGradient(
                          colors: [Colors.indigo.shade400, Colors.purple.shade500],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        "DINNER",
                        style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  AddFoodButton(
                    onTap: () {
                      Get.dialog(AddFoodDialog(), barrierDismissible: false);
                    },
                  ),
                ],
              ),

              SizedBox(height: 20.h),

              Column(
                children: [
                  Row(
                    children: [
                      StaticIconContainer.build(
                        icon: Icons.cookie,
                        gradient: LinearGradient(
                          colors: [Colors.pink.shade400, Colors.red.shade400],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        "SNACKS",
                        style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  AddFoodButton(
                    onTap: () {
                      Get.dialog(AddFoodDialog(), barrierDismissible: false);
                    },
                  ),
                ],
              ),

              SizedBox(height: 16.h),
              Text(
                "Today's Meals",
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade700,
                ),
              ),
              SizedBox(height: 8.h),
              Obx(() {
                final meals = nutritionController.todayMeals;
                if (meals.isEmpty) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    child: Text(
                      'No meals logged yet. Add breakfast, lunch, or snacks to see them here.',
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 14.sp),
                    ),
                  );
                }
                return Column(
                  children: meals
                      .map(
                        (MealEntry meal) => Container(
                          width: double.infinity,
                          margin: EdgeInsets.symmetric(vertical: 6.h),
                          padding: EdgeInsets.all(12.w),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.r),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 6,
                                offset: Offset(0, 3.h),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    meal.name,
                                    style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
                                  ),
                                  SizedBox(height: 4.h),
                                  Text(
                                    meal.mealType,
                                    style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade600),
                                  ),
                                ],
                              ),
                              Text(
                                '${meal.protein.toStringAsFixed(0)}g protein',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green.shade700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                );
              }),

              SizedBox(height: 20.h),

              SizedBox(height: 15.h),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "DAILY TOTALS",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  SizedBox(height: 10.h),

                  Column(
                    children: [
                      // First Row
                      Row(
                        children: [
                          Expanded(
                            child: BuildCards(
                              title: "CALORIES",
                              data: formatHealthNum(healthController.totalActiveEnergyKcal.value),
                              icon: Icons.local_fire_department,
                              gradient: LinearGradient(colors: [Colors.orange, Colors.deepOrange]),
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: BuildCards(
                              title: "PROTEIN",
                              // data: "0g",
                              data: formatHealthNum(healthController.totalActiveEnergyKcal.value),
                              icon: FontAwesomeIcons.drumstickBite,
                              gradient: LinearGradient(
                                colors: [Color(0xFF60A5FA), Color(0xFF0891B2)],
                              ),
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: BuildCards(
                              title: "FAT",
                              data: "0g",
                              icon: Icons.opacity,
                              gradient: LinearGradient(
                                colors: [Color(0xFF22D3EE), Color(0xFF14B8A6)],
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 10.h),

                      // Second Row
                      Row(
                        children: [
                          Expanded(
                            child: BuildCards(
                              title: "CARBS",
                              data: "0g",
                              icon: FontAwesomeIcons.cookie,
                              gradient: LinearGradient(
                                colors: [Colors.amber.shade400, Colors.yellow.shade500],
                              ),
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: BuildCards(
                              title: "WATER",
                              data: "8/8",
                              icon: FontAwesomeIcons.droplet,
                              gradient: LinearGradient(
                                colors: [Colors.blue.shade300, Colors.blue.shade500],
                              ),
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: BuildCards(
                              title: "MEALS",
                              data: "0/4",
                              icon: FontAwesomeIcons.utensils,
                              gradient: LinearGradient(
                                colors: [Colors.green.shade400, Colors.green.shade600],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
