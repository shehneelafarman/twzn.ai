import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';

class ReportController extends GetxController {
  // Reactive variable to track selected range
  var selectedRange = "7".obs; // default: Last 7 Days

  // Reactive variable to control visibility of report content
  var showReportContent = false.obs;

  // Method to change the selected range
  void selectRange(String range) {
    selectedRange.value = range;
    // Optional: reset content visibility when range changes
    showReportContent.value = false;
  }

  // Method for generating report
  void generateReport() {
    // You can implement actual report generation logic here
    print("Generating report for last $selectedRange days");
    // Show the content when the report is generated
    showReportContent.value = true;
  }

  // Logic to get color based on number value
  Color getColorForValue(int value) {
    if (value < 50) {
      return AppColors.error;
    } else if (value <= 80) {
      return AppColors.warning;
    } else {
      return AppColors.success;
    }
  }
}
