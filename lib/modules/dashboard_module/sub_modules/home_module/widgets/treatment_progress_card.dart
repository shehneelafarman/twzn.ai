import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';

class TreatmentProgressCard extends StatelessWidget {
  final String data;
  final String caption;

  TreatmentProgressCard({super.key, required this.data, required this.caption});

  final ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: themeController.background,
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
          Text(
            data,
            style: AppTextStyles.subtitle.copyWith(color: themeController.text),
          ),
          SizedBox(height: 8.h),
          Text(
            caption,
            style: AppTextStyles.caption.copyWith(color: themeController.textSecondary,),
          ),
        ],
      ),
    );
  }
}
