import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';

class TitledContainerWidget extends StatelessWidget {
  final String title;
  final Widget child;

  const TitledContainerWidget({
    super.key,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title text
        Text(
          title,
          style: TextStyle(
            color: themeController.text,
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            height: 28 / 20, // line height
          ),
        ),
        SizedBox(height: 12.h), // space between title and container

        // The container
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
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: child,
        ),
      ],
    );
  }
}
