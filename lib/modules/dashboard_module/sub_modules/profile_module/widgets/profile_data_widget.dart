import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';

class ProfileDataWidget extends StatelessWidget {
  final String text;
  final String subText;

  const ProfileDataWidget({
    super.key,
    required this.text,
    required this.subText,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(
      () => Column(
        children: [
          Text(
            text,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: themeController.text,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            subText,
            style: TextStyle(
              fontSize: 14.sp,
              color: themeController.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
