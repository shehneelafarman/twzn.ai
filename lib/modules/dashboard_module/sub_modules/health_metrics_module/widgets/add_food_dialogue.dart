import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/health_metrics_module/controllers/nutrition_controller.dart';

class AddFoodDialog extends StatelessWidget {
  AddFoodDialog({super.key});

  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController proteinCtrl = TextEditingController();
  final RxString mealType = 'Breakfast'.obs;
  final List<String> mealTypes = const ['Breakfast', 'Lunch', 'Dinner', 'Snack'];
  final NutritionController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      insetPadding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Add Food",
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close, size: 20.r, color: Colors.grey.shade600),
                    onPressed: () => Get.back(),
                  ),
                ],
              ),

              SizedBox(height: 12.h),

              /// Food Name
              _buildLabel("Food Name"),
              _buildInput(hint: "e.g., Greek Yogurt", controller: nameCtrl),

              SizedBox(height: 12.h),

              /// Quantity
              _buildLabel("Quantity"),
              _buildInput(hint: "e.g., 1 cup"),

              SizedBox(height: 12.h),

              /// Calories + Protein
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel("Calories"),
                        _buildInput(type: TextInputType.number),
                      ],
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel("Protein (g)"),
                        _buildInput(type: TextInputType.number, controller: proteinCtrl),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 12.h),

              /// Carbs + Fat
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel("Carbs (g)"),
                        _buildInput(type: TextInputType.number),
                      ],
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel("Fat (g)"),
                        _buildInput(type: TextInputType.number),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20.h),

              /// Meal type selector
              SizedBox(height: 12.h),
              _buildLabel("Meal Type"),
              Obx(() {
                return DropdownButtonFormField<String>(
                  value: mealType.value,
                  items: mealTypes
                      .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) mealType.value = v;
                  },
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
                  ),
                );
              }),

              SizedBox(height: 20.h),

              /// Add Food Button
              SizedBox(
                width: double.infinity,
                height: 52.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    padding: EdgeInsets.zero,
                  ),
                  onPressed: () async {
                    final protein = double.tryParse(proteinCtrl.text.trim()) ?? 0;
                    final name = nameCtrl.text.trim().isEmpty ? 'Meal' : nameCtrl.text.trim();
                    await controller.addMeal(
                      mealType: mealType.value,
                      name: name,
                      protein: protein,
                    );
                    Get.back();
                  },
                  child: Ink(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Colors.green, Colors.teal],
                      ),
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    child: Center(
                      child: Text(
                        "Add Food",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Reusable widgets
  Widget _buildLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 13.sp,
        fontWeight: FontWeight.w600,
        color: Colors.grey.shade700,
      ),
    );
  }

  Widget _buildInput({String? hint, TextInputType type = TextInputType.text, TextEditingController? controller}) {
    return TextField(
      controller: controller,
      keyboardType: type,
      style: TextStyle(fontSize: 14.sp),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey.shade600),
        isDense: true,
        contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
        filled: true,
        fillColor: Colors.grey.shade200,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: Colors.grey.shade400, width: 0.6),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: Colors.grey.shade400, width: 0.6),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: Colors.grey.shade600, width: 0.8),
        ),
      ),
    );
  }
}
