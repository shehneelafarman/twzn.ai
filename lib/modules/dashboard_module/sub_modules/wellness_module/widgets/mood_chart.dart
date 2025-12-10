import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/wellness_module/models/mood_data.dart';

class MoodChart extends StatelessWidget {
  final List<MoodData> moodData;
  const MoodChart({super.key, required this.moodData});

  @override
  Widget build(BuildContext context) {
    return SfCartesianChart(
      tooltipBehavior: TooltipBehavior(enable: true),
      // Hide all borders except bottom X-axis
      plotAreaBorderWidth: 0, // removes the default border around chart
      primaryXAxis: DateTimeAxis(
        intervalType: DateTimeIntervalType.days,
        dateFormat: DateFormat('MMM d'),
        majorGridLines: const MajorGridLines(width: 0), // no horizontal grid
        axisLine: AxisLine(width: 1.w), // only bottom line
      ),
      primaryYAxis: NumericAxis(
        isVisible: false, // hide Y-axis completely
      ),
      series: <CartesianSeries<dynamic, dynamic>>[
        SplineSeries<MoodData, DateTime>(
          dataSource: moodData,
          xValueMapper: (MoodData data, _) => data.date,
          yValueMapper: (MoodData data, _) => data.moodValue,
          color: Colors.deepPurple,
          width: 2.w,
          markerSettings: const MarkerSettings(isVisible: false), // No dots
        ),
      ],
    );
  }
}
