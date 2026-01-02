import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';

class ProgressRingWidget extends StatelessWidget {
  final String title;
  final String value;
  final String total;
  final double percent;

  ProgressRingWidget({
    super.key,
    required this.title,
    required this.value,
    required this.total,
    required this.percent,
  });

  final ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return CircularPercentIndicator(
      radius: 90,
      lineWidth: 15,
      percent: percent,
      backgroundColor: themeController.textSecondary.withOpacity(0.4),
      progressColor: AppColors.darkPrimary,
      circularStrokeCap: CircularStrokeCap.round,
      center: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: AppTextStyles.title.copyWith(color: themeController.text),
          ),
          Text(
            total,
            style: AppTextStyles.caption.copyWith(
              color: themeController.textSecondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: AppTextStyles.caption.copyWith(
              color: themeController.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
