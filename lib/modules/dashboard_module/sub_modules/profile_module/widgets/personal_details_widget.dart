import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';

class PersonalDetailsWidget extends StatelessWidget {
  final String? title;
  final List<Widget>? children; // Accept children

  const PersonalDetailsWidget({super.key, required this.title, this.children});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title ?? '',
            style: TextStyle(
              color: themeController.text,
              fontSize: 20.sp,
              height: 28 / 20, // Line height
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 25.h),
            decoration: BoxDecoration(
              color: themeController.surface,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 12,
                  spreadRadius: 2,
                  offset: Offset(0, 6), // shadow position (x, y)
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children ?? [], // display passed children
            ),
          ),
        ],
      ),
    );
  }
}
