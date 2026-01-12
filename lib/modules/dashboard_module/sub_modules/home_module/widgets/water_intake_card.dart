import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';

class WaterIntakeCard extends StatelessWidget {
  final int currentGlasses;
  final int totalGlasses;
  final VoidCallback onAdd;

  WaterIntakeCard({
    super.key,
    required this.currentGlasses,
    this.totalGlasses = 8,
    required this.onAdd,
  });

  final ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    double progress = currentGlasses / totalGlasses;
    bool isFull = currentGlasses >= totalGlasses;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: themeController.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            spreadRadius: 2,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.local_drink, color: AppColors.darkPrimary, size: 40.sp),
          SizedBox(height: 8.w),
          Text(
            '$currentGlasses / $totalGlasses glasses',
            style: AppTextStyles.bodySemibold.copyWith(color: themeController.text),
          ),
          SizedBox(height: 16.h),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 10,
              backgroundColor: themeController.textSecondary.withOpacity(0.4),
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.darkPrimary),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            child: ElevatedButton(
              onPressed: isFull ? null : onAdd,
              style: ElevatedButton.styleFrom(
                backgroundColor: isFull
                    ? AppColors.darkTextSecondary.withOpacity(0.3)
                    : AppColors.darkPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              child: isFull
                  ? const Text(
                      "Completed",
                      style: TextStyle(color: AppColors.lightTextSecondary),
                    )
                  : const Icon(Icons.add, color: AppColors.darkText, size: 24),
            ),
          ),
        ],
      ),
    );
  }
}
