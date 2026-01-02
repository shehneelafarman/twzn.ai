import 'package:animated_emoji/animated_emoji.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';

class RecentMoodEntryCard extends StatelessWidget {
  final AnimatedEmoji animatedEmoji; // Use AnimatedEmoji here
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  RecentMoodEntryCard({
    super.key,
    required this.animatedEmoji,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  final ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      margin: EdgeInsets.symmetric(vertical: 6.h),
      decoration: BoxDecoration(
        color: themeController.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Texts
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodySemibold.copyWith(
                    color: themeController.text,
                    fontSize: 16.sp,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  subtitle,
                  style: AppTextStyles.caption.copyWith(
                    color: themeController.textSecondary,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            ),
          ),
          // Spacer(),
          // Animated Emoji
          animatedEmoji,
        ],
      ),
    );
  }
}
