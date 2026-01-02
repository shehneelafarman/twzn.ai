import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';

class QuickActionsCards extends StatelessWidget {
  final IconData emoji;
  final String title;
  final VoidCallback onTap; 

  QuickActionsCards({
    super.key,
    required this.emoji,
    required this.title,
    required this.onTap, 
  });

  final ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16.w),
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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 55.h,
              width: 55.w,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 196, 215, 236),
                borderRadius: BorderRadius.circular(30.r),
              ),
              child: Icon(emoji, size: 28.sp, color: AppColors.lightPrimary),
            ),
            SizedBox(height: 8.h),
            Text(
              title,
              style: AppTextStyles.caption.copyWith(
                color: themeController.text,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
