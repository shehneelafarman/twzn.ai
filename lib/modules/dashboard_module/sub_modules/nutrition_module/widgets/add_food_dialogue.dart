import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class AddFoodDialog extends StatelessWidget {
  const AddFoodDialog({super.key});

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
              _buildInput(hint: "e.g., Greek Yogurt"),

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
                        _buildInput(type: TextInputType.number),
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
                  onPressed: () {
                    // TODO: handle save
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

  Widget _buildInput({String? hint, TextInputType type = TextInputType.text}) {
    return TextField(
      keyboardType: type,
      style: TextStyle(fontSize: 14.sp),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey.shade600),
        isDense: true,

        // 🔹 Adjust height here
        contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),

        // 🔹 Grey background
        filled: true,
        fillColor: Colors.grey.shade200,

        // 🔹 Thin border (normal)
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: Colors.grey.shade400, width: 0.6),
        ),

        // 🔹 Enabled state
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: Colors.grey.shade400, width: 0.6),
        ),

        // 🔹 Focused state
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: Colors.grey.shade600, width: 0.8),
        ),
      ),
    );
  }
}
