import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/models/meal_model.dart';
import '../controllers/add_meal_controller.dart';

class AddMealDialog extends StatelessWidget {
  final Function(MealModel) onAddMeal;
  AddMealDialog({super.key, required this.onAddMeal});

  final AddMealController controller = Get.put(AddMealController());
  final ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: themeController.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      child: Container(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Add Meal",
              style: AppTextStyles.subtitle.copyWith(
                color: themeController.text,
              ),
            ),
            SizedBox(height: 20.h),
            Obx(
              () => SizedBox(
                height: 50.h, // set height
                child: DropdownButtonFormField<String>(
                  value: controller.selectedMealType.value.isEmpty
                      ? null
                      : controller.selectedMealType.value,
                  decoration: InputDecoration(
                    labelText: "Meal Type",
                    labelStyle: TextStyle(color: AppColors.lightTextSecondary),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: AppColors.lightTextSecondary,
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: AppColors.darkPrimary,
                        width: 1,
                      ),
                    ),
                    floatingLabelStyle: TextStyle(color: AppColors.darkPrimary),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                  ),

                  // Selected value text style
                  style: TextStyle(
                    color: themeController.text, // ✅ selected value color
                  ),

                  items: controller.mealTypes.map((type) {
                    return DropdownMenuItem<String>(
                      value: type,
                      child: Text(
                        type,
                        style: TextStyle(
                          color: controller.selectedMealType.value == type
                              ? themeController
                                    .text // ✅ selected item text color
                              : AppColors
                                    .lightTextSecondary, // unselected items
                        ),
                      ),
                    );
                  }).toList(),

                  onChanged: (value) => controller.setMealType(value!),
                ),
              ),
            ),

            SizedBox(height: 12.h),
            _buildField(
              controller: controller.foodItemController,
              label: "Food Item",
            ),
            SizedBox(height: 12.h),
            _buildField(
              controller: controller.caloriesController,
              label: "Calories",
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 12.h),
            _buildField(
              controller: controller.proteinController,
              label: "Protein (g)",
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    Get.back();
                    Get.delete<AddMealController>();
                  },
                  child: Text(
                    "Cancel",
                    style: TextStyle(color: AppColors.darkTextSecondary),
                  ),
                ),
                SizedBox(width: 12.w),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.darkPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  onPressed: () {
                    if (!controller.validate()) return;
                    final meal = MealModel(
                      mealType: controller.selectedMealType.value,
                      foodItem: controller.foodItemController.text,
                      calories: int.parse(controller.caloriesController.text),
                      protein: int.parse(controller.proteinController.text),
                      timestamp: Timestamp.now(),
                    );
                    onAddMeal(meal); // Send meal to controller
                    Get.back();
                  },
                  child: Text(
                    "Add",
                    style: TextStyle(color: AppColors.darkText),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return SizedBox(
      height: 50.h, // set fixed height
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: TextStyle(
          color: themeController.text, // text color for typed input
          fontSize: 16.sp,
        ),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: AppColors.lightTextSecondary),

          // Default border
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),

          // Border when not focused
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: AppColors.lightTextSecondary,
              width: 1,
            ),
          ),

          // Border when focused
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: AppColors.darkPrimary, // focus color
              width: 1,
            ),
          ),

          // Label color when focused
          floatingLabelStyle: TextStyle(color: AppColors.darkPrimary),
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        ),
      ),
    );
  }
}
