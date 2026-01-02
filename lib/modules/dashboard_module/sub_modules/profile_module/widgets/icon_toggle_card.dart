import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';

class IconToggleCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isToggled;
  final ValueChanged<bool> onToggle;

  const IconToggleCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isToggled,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      elevation: 2,
      color: themeController.surface,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
        child: Row(
          children: [
            // Icon
            Icon(
              icon,
              size: 28.sp,
              color: themeController.primary,
            ),
            SizedBox(width: 16.w),

            // Title & subtitle
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.bodySemibold.copyWith(
                      color: themeController.text,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    subtitle,
                    style: AppTextStyles.caption.copyWith(
                      color: themeController.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            // Toggle switch
            Transform.scale(
              scale: 0.8,
              child: Switch(
                value: isToggled,
                onChanged: onToggle,
                activeColor: Color(0xFF3B82F6 ),
                inactiveThumbColor:
                    themeController.textSecondary.withOpacity(0.5),
                inactiveTrackColor:
                    themeController.textSecondary.withOpacity(0.2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
