import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/nutrition_module/widgets/add_food_button.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/nutrition_module/widgets/static_icon_container.dart';

class NutritionScreen extends StatelessWidget {
  const NutritionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double current = 68;
    double goal = 85;
    double progress = current / goal;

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

      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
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
                    "Protein",
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  SizedBox(height: 10.h),

                  // Progress bar
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20.r),
                    child: Container(
                      height: 45.h,
                      decoration: BoxDecoration(color: Colors.green.shade100),
                      child: Stack(
                        children: [
                          // Background visible on unfilled area
                          Positioned.fill(
                            child: LinearProgressIndicator(
                              value: progress,
                              minHeight: 45.h,
                              backgroundColor: Colors.transparent,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Color(0xFF7ED957),
                              ),
                            ),
                          ),

                          // TEXTS INSIDE PROGRESS BAR
                          Positioned.fill(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12.w),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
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
                  ),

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
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                AddFoodButton(
                  onTap: () {
                    print('Add Food clicked');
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
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                AddFoodButton(
                  onTap: () {
                    print('Add Food clicked');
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
                        colors: [
                          Colors.indigo.shade400,
                          Colors.purple.shade500,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      "DINNER",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                AddFoodButton(
                  onTap: () {
                    print('Add Food clicked');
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
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                AddFoodButton(
                  onTap: () {
                    print('Add Food clicked');
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
