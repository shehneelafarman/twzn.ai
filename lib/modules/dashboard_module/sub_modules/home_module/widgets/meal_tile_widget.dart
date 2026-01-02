import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';

class MealTileWidget extends StatelessWidget {
  final String title;
  final String time;
  final String calories;
  final String protein;

  MealTileWidget({
    super.key,
    required this.title,
    required this.time,
    required this.calories,
    required this.protein,
  });

  final ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.bodySemibold.copyWith(
                  color: themeController.text,
                ),
              ),
              SizedBox(height: 6),
              Text(
                time,
                style: AppTextStyles.caption.copyWith(
                  color: themeController.textSecondary,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                calories,
                style: AppTextStyles.caption.copyWith(
                  color: themeController.textSecondary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                protein,
                style: AppTextStyles.caption.copyWith(
                  color: themeController.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
