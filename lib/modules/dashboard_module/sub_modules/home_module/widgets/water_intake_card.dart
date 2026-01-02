import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';

class WaterIntakeCard extends StatelessWidget {
  final int currentGlasses;
  final int totalGlasses;

  WaterIntakeCard({
    super.key,
    required this.currentGlasses,
    this.totalGlasses = 8,
  });

  final ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    // Calculate progress as a fraction
    double progress = currentGlasses / totalGlasses;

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
          const SizedBox(width: 8),
          Text(
            '$currentGlasses / $totalGlasses glasses',
            style: AppTextStyles.bodySemibold.copyWith(
              color: themeController.text,
            ),
          ),

          const SizedBox(height: 16),

          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 10,
              borderRadius: BorderRadius.circular(12.r),
              backgroundColor: themeController.textSecondary.withOpacity(0.4),
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.darkPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
