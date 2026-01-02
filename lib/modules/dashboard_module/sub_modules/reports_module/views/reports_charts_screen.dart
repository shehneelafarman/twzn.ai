import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';

class ReportsCharts extends StatelessWidget {
  ReportsCharts({super.key});

  final ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Recovery Score Line Chart
          Text(
            "Recovery Score",
            style: AppTextStyles.bodySemibold.copyWith(
              color: themeController.text,
            ),
          ),
          SizedBox(height: 8.h),
          // Recovery Score Line Chart
          Container(
            height: 220,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: LineChart(
              LineChartData(
                backgroundColor: Colors.white,
                minY: 0,
                maxY: 80,
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 16,
                      reservedSize: 30,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          "${value.toInt()}%",
                          style: TextStyle(fontSize: 10, color: Colors.grey),
                        );
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        List<String> dates = [
                          '12/19',
                          '12/20',
                          '12/21',
                          '12/22',
                          '12/23',
                          '12/24',
                          '12/25',
                        ];
                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            dates[value.toInt()],
                            style: TextStyle(fontSize: 10, color: Colors.grey),
                          ),
                        );
                      },
                    ),
                  ),
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                gridData: FlGridData(
                  show: true,
                  horizontalInterval: 16,
                  drawVerticalLine: true,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: Colors.green.withOpacity(0.4),
                      strokeWidth: 1,
                      dashArray: [5, 5],
                    );
                  },
                  getDrawingVerticalLine: (value) {
                    return FlLine(
                      color: Colors.green.withOpacity(0.4),
                      strokeWidth: 1,
                      dashArray: [5, 5],
                    );
                  },
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border.all(color: Colors.grey.withOpacity(0.5)),
                ),
                lineBarsData: [
                  LineChartBarData(
                    spots: [
                      FlSpot(0, 64),
                      FlSpot(1, 70),
                      FlSpot(2, 66),
                      FlSpot(3, 72),
                      FlSpot(4, 68),
                      FlSpot(5, 75),
                      FlSpot(6, 78),
                    ],
                    isCurved: true,
                    barWidth: 3,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) {
                        return FlDotCirclePainter(
                          radius: 4,
                          color: Colors.green, //dot color
                          strokeWidth: 0,
                        );
                      },
                    ),
                    color: Colors.green.withOpacity(0.4), // line color
                    belowBarData: BarAreaData(
                      show: true,
                      color: Colors.green.withOpacity(0.2), // green dotted area
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Row(
                children: [
                  Container(
                    height: 13.h,
                    width: 13.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.success,
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    "67-100% Green",
                    style: TextStyle(
                      fontSize: 10.sp,
                    ).copyWith(color: themeController.textSecondary),
                  ),
                ],
              ),
              Row(
                children: [
                  Container(
                    height: 13.h,
                    width: 13.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.warning,
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    "34-66% Yellow",
                    style: TextStyle(
                      fontSize: 10.sp,
                    ).copyWith(color: themeController.textSecondary),
                  ),
                ],
              ),
              Row(
                children: [
                  Container(
                    height: 13.h,
                    width: 13.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.error,
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    "0-33% Red",
                    style: TextStyle(
                      fontSize: 10.sp,
                    ).copyWith(color: themeController.textSecondary),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: 20.h),

          // Medication Adherence Bar Chart
          Text(
            "Medication Adherence",
            style: AppTextStyles.bodySemibold.copyWith(
              color: themeController.text,
            ),
          ),
          SizedBox(height: 8.h),
          Container(
            height: 220, // slightly larger to accommodate padding
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white, // white background
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: BarChart(
              BarChartData(
                maxY: 100,
                titlesData: FlTitlesData(
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 25,
                      reservedSize: 30,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          "${value.toInt()}%",
                          style: TextStyle(fontSize: 10, color: Colors.grey),
                        );
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        List<String> weeks = ['W1', 'W2', 'W3', 'W4'];
                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            weeks[value.toInt()],
                            style: TextStyle(fontSize: 10, color: Colors.grey),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: true,
                  horizontalInterval: 25,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: Colors.blue.withOpacity(0.4),
                      strokeWidth: 1,
                      dashArray: [5, 5],
                    );
                  },
                  getDrawingVerticalLine: (value) {
                    return FlLine(
                      color: Colors.blue.withOpacity(
                        0.4,
                      ), // same color as horizontal
                      strokeWidth: 1,
                      dashArray: [5, 5], // dotted style
                    );
                  },
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border.all(
                    color: Colors.grey.withOpacity(0.5),
                    width: 1,
                    style: BorderStyle.solid,
                  ),
                ),
                barGroups: [
                  BarChartGroupData(
                    x: 0,
                    barRods: [
                      BarChartRodData(
                        toY: 85,
                        color: Colors.blue.withOpacity(0.4),
                        width: 20,
                        borderRadius: BorderRadius.zero,
                      ),
                    ],
                  ),
                  BarChartGroupData(
                    x: 1,
                    barRods: [
                      BarChartRodData(
                        toY: 90,
                        color: Colors.blue.withOpacity(0.4),
                        width: 20,
                        borderRadius: BorderRadius.circular(0),
                      ),
                    ],
                  ),
                  BarChartGroupData(
                    x: 2,
                    barRods: [
                      BarChartRodData(
                        toY: 88,
                        color: Colors.blue.withOpacity(0.4),
                        width: 20,
                        borderRadius: BorderRadius.circular(0),
                      ),
                    ],
                  ),
                  BarChartGroupData(
                    x: 3,
                    barRods: [
                      BarChartRodData(
                        toY: 0,
                        color: Colors.blue.withOpacity(0.4),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 20.h),

          // Mood Patterns Line Chart
          Text(
            "Mood Patterns",
            style: AppTextStyles.bodySemibold.copyWith(
              color: themeController.text,
            ),
          ),
          SizedBox(height: 8.h),
          Container(
            height: 220, // slightly larger to accommodate padding
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white, // white background
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: LineChart(
              LineChartData(
                minY: 1,
                maxY: 5,
                titlesData: FlTitlesData(
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 1,
                      reservedSize: 20,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          value.toInt().toString(),
                          style: TextStyle(fontSize: 10, color: Colors.grey),
                        );
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        List<String> dates = [
                          '12/19',
                          '12/20',
                          '12/21',
                          '12/22',
                          '12/23',
                          '12/24',
                          '12/25',
                        ];
                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            dates[value.toInt()],
                            style: TextStyle(fontSize: 10, color: Colors.grey),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                gridData: FlGridData(
                  show: true,
                  horizontalInterval: 1,
                  drawVerticalLine: true,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: Colors.orange.withOpacity(0.4),
                      strokeWidth: 1,
                      dashArray: [5, 5],
                    );
                  },
                  getDrawingVerticalLine: (value) {
                    return FlLine(
                      color: Colors.orange.withOpacity(0.4),
                      strokeWidth: 1,
                      dashArray: [5, 5],
                    );
                  },
                ),

                borderData: FlBorderData(
                  show: true,
                  border: Border.all(
                    color: Colors.grey.withOpacity(0.5),
                    width: 1,
                    style: BorderStyle.solid,
                  ),
                ),
                lineBarsData: [
                  LineChartBarData(
                    spots: [
                      FlSpot(0, 3),
                      FlSpot(1, 4),
                      FlSpot(2, 3),
                      FlSpot(3, 4),
                      FlSpot(4, 5),
                      FlSpot(5, 4),
                      FlSpot(6, 4),
                    ],
                    isCurved: true,
                    barWidth: 3,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) {
                        return FlDotCirclePainter(
                          radius: 4,
                          color: Colors.orange,
                          strokeWidth: 0,
                        );
                      },
                    ),
                    color: Colors.orange.withOpacity(0.4),
                    belowBarData: BarAreaData(
                      show: true,
                      color: Colors.orange.withOpacity(0.2),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Row(
                children: [
                  Container(
                    height: 13.h,
                    width: 13.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.success,
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    "Great",
                    style: TextStyle(
                      fontSize: 10.sp,
                    ).copyWith(color: themeController.textSecondary),
                  ),
                ],
              ),
              Row(
                children: [
                  Container(
                    height: 13.h,
                    width: 13.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.warning,
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    "Okay",
                    style: TextStyle(
                      fontSize: 10.sp,
                    ).copyWith(color: themeController.textSecondary),
                  ),
                ],
              ),
              Row(
                children: [
                  Container(
                    height: 13.h,
                    width: 13.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.error,
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    "Low",
                    style: TextStyle(
                      fontSize: 10.sp,
                    ).copyWith(color: themeController.textSecondary),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: 20.h),

          // Weight Progress Line Chart
          Text(
            "Weight Progress",
            style: AppTextStyles.bodySemibold.copyWith(
              color: themeController.text,
            ),
          ),
          SizedBox(height: 8.h),
          Container(
            height: 220, // slightly larger to accommodate padding
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white, // white background
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: LineChart(
              LineChartData(
                minY: 82.8,
                maxY: 85.0,
                titlesData: FlTitlesData(
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      interval: 0.1,
                      getTitlesWidget: (value, meta) {
                        const leftValues = [82.8, 83.3, 83.9, 84.5, 85.0];
                        double roundedValue = double.parse(
                          value.toStringAsFixed(1),
                        );
                        if (leftValues.contains(roundedValue)) {
                          return Text(
                            roundedValue.toStringAsFixed(1),
                            style: TextStyle(fontSize: 10, color: Colors.grey),
                          );
                        }
                        return Container(); // hide other ticks
                      },
                    ),
                  ),

                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        List<String> dates = [
                          '12/19',
                          '12/20',
                          '12/21',
                          '12/22',
                          '12/23',
                          '12/24',
                          '12/25',
                        ];
                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            dates[value.toInt()],
                            style: TextStyle(fontSize: 10, color: Colors.grey),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                gridData: FlGridData(
                  show: true,
                  horizontalInterval: 0.595,
                  drawVerticalLine: true,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: Colors.blue.withOpacity(0.4),
                      strokeWidth: 1,
                      dashArray: [5, 5],
                    );
                  },
                  getDrawingVerticalLine: (value) {
                    return FlLine(
                      color: Colors.blue.withOpacity(0.4),
                      strokeWidth: 1,
                      dashArray: [5, 5],
                    );
                  },
                ),

                borderData: FlBorderData(
                  show: true,
                  border: Border.all(
                    color: Colors.grey.withOpacity(0.5),
                    width: 1,
                    style: BorderStyle.solid,
                  ),
                ),
                lineBarsData: [
                  LineChartBarData(
                    spots: [
                      FlSpot(0, 85.0),
                      FlSpot(1, 84.5),
                      FlSpot(2, 84.2),
                      FlSpot(3, 83.8),
                      FlSpot(4, 83.4),
                      FlSpot(5, 83.0),
                      FlSpot(6, 82.8),
                    ],
                    isCurved: true,
                    barWidth: 3,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) {
                        return FlDotCirclePainter(
                          radius: 4,
                          color:
                              Colors.blue, // dot color DIFFERENT from the line
                          strokeWidth: 0,
                        );
                      },
                    ),
                    color: Colors.blue.withOpacity(0.4),
                    belowBarData: BarAreaData(
                      show: true,
                      color: Colors.blue.withOpacity(0.2),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16.h),
          Center(
            child: Text(
              "Target: 80kg",
              style: TextStyle(
                fontSize: 10.sp,
              ).copyWith(color: themeController.textSecondary),
            ),
          ),
        ],
      ),
    );
  }
}
