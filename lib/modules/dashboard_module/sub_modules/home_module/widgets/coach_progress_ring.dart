import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';

class CoachProgressRing extends StatelessWidget {
  final String title;
  final String value;
  final String total;
  final double percent;
  final String caption;
  final Color color;

  CoachProgressRing({
    super.key,
    required this.title,
    required this.value,
    required this.total,
    required this.percent,
    required this.caption,
    required this.color,
  });

  final ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Title above the circular indicator
        Text(
          title,
          style: AppTextStyles.caption.copyWith(
            color: themeController.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),

        // Circular progress indicator
        CircularPercentIndicator(
          radius: 60,
          lineWidth: 11,
          percent: percent,
          backgroundColor: themeController.textSecondary.withOpacity(0.4),
          progressColor: AppColors.success,
          circularStrokeCap: CircularStrokeCap.round,
          center: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                value,
                style: AppTextStyles.subtitle.copyWith(
                  color: themeController.text,
                ),
              ),
              Text(
                total,
                style: AppTextStyles.caption.copyWith(
                  color: themeController.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          caption,
          style: AppTextStyles.caption.copyWith(
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
