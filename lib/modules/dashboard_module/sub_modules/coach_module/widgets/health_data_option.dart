import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

Widget healthDataOption<T extends num>({
  required String label,
  required Rx<T> healthValue,
  Gradient? healthGradient,           // ← gradient support
  required IconData healthIcon,
}) {
  return Container(
    height: Get.height * 0.16,
    padding: EdgeInsets.symmetric(vertical: 20.w, horizontal: 12.w),
    decoration: BoxDecoration(           // used if gradient is null
      gradient: healthGradient,       // overrides color when provided
      borderRadius: BorderRadius.circular(12.r),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          flex: 2,
          child: Center(
            child: FaIcon(healthIcon, size: 40.sp, color: Colors.white),
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          flex: 4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -1,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 5.h),
              Obx(() {
                final T v = healthValue.value;
                return Text(
                  formatHealthNum(v),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 26.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    ),
  );
}

String formatHealthNum(num value) {
  final d = value.toDouble();
  String fixed = d.toStringAsFixed(2);
  fixed = fixed.replaceAll(RegExp(r'([.]*0+)$'), '');
  return fixed;
}
