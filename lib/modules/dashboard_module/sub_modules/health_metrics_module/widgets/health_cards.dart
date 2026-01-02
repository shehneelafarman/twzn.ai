import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';

class HealthCards extends StatelessWidget {
  final String title;
  final String data;
  final String subText;
  final Color color;
  HealthCards({
    super.key,
    required this.title,
    required this.data,
    required this.subText,
    required this.color,
  });

  final ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.caption.copyWith(
              color: themeController.text,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            data,
            style: AppTextStyles.subtitle.copyWith(color: themeController.text),
          ),
          SizedBox(height: 12.h),
          Text(subText, style: AppTextStyles.caption.copyWith(color: color)),
        ],
      ),
    );
  }
}
