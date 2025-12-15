import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/wellness_module/controllers/welness_controller.dart';

class MoodChart extends StatelessWidget {
  MoodChart({super.key});

  final WellnessController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final history = controller.moodHistory;
      if (history.isEmpty) {
        return const SizedBox(
          height: 200,
          child: Center(child: Text('No mood data yet')),
        );
      }

      final spots = controller.spots;
      final startDate = history.first.date;

      String formatDateLabel(double value) {
        if (value < 0 || value >= history.length) return '';
        final day = startDate.add(Duration(days: value.toInt()));
        return DateFormat('MMM d').format(day);
      }

      return SizedBox(
        height: 200,
        child: LineChart(
          LineChartData(
            minY: 0,
            maxY: 10,
            titlesData: FlTitlesData(
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  interval: 5,
                  getTitlesWidget: (value, meta) {
                    if (value % 1 != 0 || value < 0 || value >= history.length) {
                      return const SizedBox.shrink();
                    }
                    return Text(
                      formatDateLabel(value),
                      style: const TextStyle(fontSize: 12),
                    );
                  },
                ),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              rightTitles: AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              topTitles: AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
            ),
            gridData: FlGridData(show: false),
            borderData: FlBorderData(show: false),
            lineBarsData: [
              LineChartBarData(
                spots: spots,
                isCurved: true,
                barWidth: 3,
                dotData: FlDotData(show: false),
                gradient: const LinearGradient(
                  colors: [Colors.blue, Colors.green],
                ),
                belowBarData: BarAreaData(
                  show: true,
                  gradient: LinearGradient(
                    colors: [
                      Colors.blue.withOpacity(0.3),
                      Colors.green.withOpacity(0.3),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
