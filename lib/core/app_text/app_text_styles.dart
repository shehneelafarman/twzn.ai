import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextStyles {
  // Title - 32px, lineHeight 40px, Bold
  static TextStyle title = TextStyle(
    fontSize: 32.sp,
    height: 40 / 32,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  // Subtitle - 20px, lineHeight 28px, Bold
  static TextStyle subtitle = TextStyle(
    fontSize: 20.sp,
    height: 28 / 20,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  // Body - 16px, lineHeight 24px, Regular
  static TextStyle body = TextStyle(
    fontSize: 16.sp,
    height: 24 / 16,
    fontWeight: FontWeight.normal,
    color: Colors.white,
  );

  // Body Semibold - 16px, lineHeight 24px, SemiBold
  static TextStyle bodySemibold = TextStyle(
    fontSize: 16.sp,
    height: 24 / 16,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  // Caption - 14px, lineHeight 20px, Regular
  static TextStyle caption = TextStyle(
    fontSize: 14.sp,
    height: 20 / 14,
    fontWeight: FontWeight.normal,
    color: Colors.grey,
  );

  // Link - 16px, Regular
  static TextStyle link = TextStyle(
    fontSize: 16.sp,
    height: 24 / 16,
    fontWeight: FontWeight.normal,
    color: Colors.blue,
  );
}
