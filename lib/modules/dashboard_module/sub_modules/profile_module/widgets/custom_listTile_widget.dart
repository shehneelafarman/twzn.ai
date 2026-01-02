import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';

class CustomListTileWidget extends StatelessWidget {
  final IconData leadingIcon;
  final String text;
  final VoidCallback onPressed;

  const CustomListTileWidget({
    super.key,
    required this.leadingIcon,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    // Get existing ThemeController instance
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(
      () => GestureDetector(
        onTap: onPressed,
        child: Container(
          height: 60.h,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          color: Colors.transparent,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    leadingIcon,
                    size: 24.sp,
                    color: AppColors.lightPrimary,
                  ),
                  SizedBox(width: 16.w),
                  Text(
                    text,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: themeController.text,
                    ),
                  ),
                ],
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 16.sp,
                color: themeController.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
