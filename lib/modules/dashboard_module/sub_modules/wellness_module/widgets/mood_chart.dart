import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MoodChart extends StatelessWidget {
  const MoodChart({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy data for 30 days
    final spots = [
      FlSpot(0, 2),
      FlSpot(3, 2.5),
      FlSpot(6, 2.2),
      FlSpot(9, 3),
      FlSpot(12, 2.8),
      FlSpot(15, 3.5),
      FlSpot(18, 3.8),
      FlSpot(21, 4),
      FlSpot(24, 3.7),
      FlSpot(27, 4.5),
      FlSpot(29, 5),
    ];

    // Assume the first day is November 1st
    final startDate = DateTime(2025, 11, 1);

    String formatDateLabel(double value) {
      final day = startDate.add(Duration(days: value.toInt()));
      return DateFormat('MMM d').format(day); // e.g., Nov 1
    }

    return SizedBox(
      height: 200,
      child: LineChart(
        LineChartData(
          minY: 0,
          maxY: 5,
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 5,
                getTitlesWidget: (value, meta) {
                  // Hide first (0) and last (29) dates
                  if (value == 0 || value == 29) return Container();
                  // Only show labels for integer x values within range
                  if (value % 1 != 0 || value < 0 || value > 29) return Container();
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
  }
}
