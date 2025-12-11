import 'package:animated_emoji/emoji.dart';
import 'package:animated_emoji/emojis.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/wellness_module/controller/welness_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/wellness_module/models/mood_data.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/wellness_module/widgets/emoji_container.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/wellness_module/widgets/health_data_option.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/wellness_module/widgets/mood_chart.dart';
import 'package:watchapp/modules/health_module/controller/health_controller.dart';

class WellnessScreen extends StatelessWidget {
  WellnessScreen({super.key});

  final HealthController healthController = Get.find();
  final WellnessController wellnessController = Get.find();

  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat('MMMM d, yyyy').format(DateTime.now());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Mental Wellness',
            style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "How are you feeling today?",
                style: TextStyle(fontSize: 35.sp, fontWeight: FontWeight.bold),
              ),
              Text(formattedDate, style: TextStyle(fontSize: 18.sp)),
              Container(
                padding: EdgeInsets.all(14.w),
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    EmojiContainer(
                      emoji: AnimatedEmoji(AnimatedEmojis.sad, size: 40.w),
                      number: "1",
                    ),
                    EmojiContainer(
                      emoji: AnimatedEmoji(AnimatedEmojis.slightlyFrowning, size: 40.w),
                      number: "3",
                    ),
                    EmojiContainer(
                      emoji: AnimatedEmoji(AnimatedEmojis.slightlyHappy, size: 40.w),
                      number: "5",
                    ),
                    EmojiContainer(
                      emoji: AnimatedEmoji(AnimatedEmojis.blush, size: 40.w),
                      number: "7",
                    ),
                    EmojiContainer(
                      emoji: AnimatedEmoji(AnimatedEmojis.smileWithBigEyes, size: 40.w),
                      number: "10",
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20.h),

              Text(
                "Mood Trends (Last 30 Days)",
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade700,
                ),
              ),
              SizedBox(height: 8.h),
              Container(
                padding: EdgeInsets.all(14.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.07),
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      height: 200.h,
                      child: MoodChart(moodData: wellnessController.last30DaysMood),
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Average Mood: 6.8", style: TextStyle(fontSize: 16.sp)),
                        Text("Trend: Improving", style: TextStyle(fontSize: 16.sp)),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 25.h),

              Text(
                "Health Data",
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade700,
                ),
              ),

              SizedBox(height: 8.h),

              Column(
                children: [
                  // First row
                  Row(
                    children: [
                      Expanded(
                        child: healthDataOption(
                          label: "Steps",
                          healthValue: healthController.totalSteps.value.toString().obs,
                          healthColor: Colors.blue.shade100,
                          healthIcon: FontAwesomeIcons.walking,
                        ),
                      ),

                      SizedBox(width: 12.w),
                      Expanded(
                        child: healthDataOption(
                          label: "Calories",
                          healthValue: healthController.totalActiveEnergyKcal.value.toString().obs,
                          healthColor: Colors.green.shade100,
                          healthIcon: FontAwesomeIcons.fireFlameCurved,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 12.h),

                  // Second row
                  Row(
                    children: [
                      Expanded(
                        child: healthDataOption(
                          label: "Heart Rate",
                          healthValue: healthController.latestHeartValue.value.toString().obs,
                          healthColor: Colors.orange.shade100,
                          healthIcon: FontAwesomeIcons.heartPulse,
                        ),
                      ),

                      SizedBox(width: 12.w),
                      Expanded(
                        child: healthDataOption(
                          label: "Sleep",
                          healthValue: healthController.totalSleepMinutes.value.toString().obs,
                          healthColor: Colors.purple.shade100,
                          healthIcon: FontAwesomeIcons.bed,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    children: [
                      Expanded(
                        child: healthDataOption(
                          label: "Distance",
                          healthValue: healthController.totalDistanceInMeter.value.toString().obs,
                          healthColor: Colors.blue.shade100,
                          healthIcon: FontAwesomeIcons.walking,
                        ),
                      ),

                      SizedBox(width: 12.w),
                      Expanded(
                        child: healthDataOption(
                          label: "Blood Oxygen",
                          healthValue: healthController.latestBloodOxygen.value.toString().obs,
                          healthColor: Colors.green.shade100,
                          healthIcon: FontAwesomeIcons.fireFlameCurved,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
