import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';

class ThemeController extends GetxController {
  // Reactive boolean to track dark mode
  RxBool isDarkMode = false.obs;

  // Toggle between light and dark mode
  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
  }

  // Getters for colors
  Color get background =>
      isDarkMode.value ? AppColors.darkBackground : AppColors.lightBackground;

  Color get primary =>
      isDarkMode.value ? AppColors.darkPrimary : AppColors.lightPrimary;

  Color get surface =>
      isDarkMode.value ? AppColors.darkSurface : AppColors.lightSurface;

  Color get text =>
      isDarkMode.value ? AppColors.darkText : AppColors.lightText;

  Color get textSecondary =>
      isDarkMode.value ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;

  Color get accent =>
      isDarkMode.value ? AppColors.darkAccent : AppColors.lightAccent;

}
