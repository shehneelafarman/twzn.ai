import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';

class InputFieldWidget extends StatelessWidget {
  final String title;
  final String placeholder;
  final TextEditingController controller;
  

  const InputFieldWidget({
    super.key,
    required this.title,
    required this.placeholder,
    required this.controller,
    required Color textColor,
    required Color backgroundColor,
    required Color placeholderColor,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16.sp,
              color: themeController.text,
            ),
          ),
          SizedBox(height: 8.h),
          TextField(
            controller: controller,
            style: TextStyle(color: themeController.text),
            decoration: InputDecoration(
              hintText: placeholder,
              hintStyle: TextStyle(color: themeController.textSecondary),
              filled: true,
              fillColor: themeController.surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
              contentPadding: EdgeInsets.symmetric(
                vertical: 12.h,
                horizontal: 12.w,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
