import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

Widget healthDataOption({
  required String label,
  required RxString healthValue,
  required Color healthColor,
  required IconData healthIcon,
}) {
  return Container(
    height: Get.height * 0.16,
    padding: EdgeInsets.symmetric(vertical: 20.w, horizontal: 12.w),
    decoration: BoxDecoration(color: healthColor, borderRadius: BorderRadius.circular(12.r)),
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
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, letterSpacing: -1),
              ),
              SizedBox(height: 5.h),
              Obx(
                () => Text(
                  formatHealthValue(healthValue.value),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,

                  style: TextStyle(fontSize: 26.sp, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),

        // FaIcon(healthIcon, size: 28, color: Colors.white),
        // SizedBox(width: 10.w),
      ],
    ),
  );
}

String formatHealthValue(String value) {
  if (value.isEmpty) return '';

  final parsed = double.tryParse(value);
  if (parsed == null) return value; // fallback if it's not a number

  // 1) format with 2 decimal places
  String fixed = parsed.toStringAsFixed(2); // e.g.  "5.00", "5.10", "5.12"

  // 2) remove trailing zeros and dot if not needed
  fixed = fixed.replaceAll(RegExp(r'([.]*0+)$'), ''); // "5", "5.1", "5.12"

  return fixed;
}
