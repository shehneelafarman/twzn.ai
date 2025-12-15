import 'package:animated_emoji/emoji.dart';
import 'package:animated_emoji/emojis.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/wellness_module/controllers/welness_controller.dart';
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
            'TWZN.AI',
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
                      onTap: () {
                        wellnessController.recordMood(1);

                        Get.showSnackbar(
                          GetSnackBar(
                            messageText: Text(
                              "You are very sad",
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            titleText: Text(
                              "Mood recorded",
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            duration: Duration(seconds: 1),
                            backgroundColor: Colors.transparent,
                            snackPosition: SnackPosition.TOP,
                            margin: EdgeInsets.all(10.w),
                            borderRadius: 10.r,
                            borderColor: Colors.grey.shade300,
                            borderWidth: 1.w,
                            padding: EdgeInsets.all(10.w),
                            boxShadows: [
                              BoxShadow(
                                color: Colors.grey.shade300,
                                blurRadius: 10.r,
                                offset: Offset(0, 10.h),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    EmojiContainer(
                      emoji: AnimatedEmoji(
                        AnimatedEmojis.slightlyFrowning,
                        size: 40.w,
                      ),
                      number: "3",
                      onTap: () {
                        wellnessController.recordMood(3);

                        Get.showSnackbar(
                          GetSnackBar(
                            messageText: Text(
                             "You feel a bit sad",
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            titleText: Text(
                              "Mood recorded",
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            duration: Duration(seconds: 1),
                            backgroundColor: Colors.transparent,
                            snackPosition: SnackPosition.TOP,
                            margin: EdgeInsets.all(10.w),
                            borderRadius: 10.r,
                            borderColor: Colors.grey.shade300,
                            borderWidth: 1.w,
                            padding: EdgeInsets.all(10.w),
                            boxShadows: [
                              BoxShadow(
                                color: Colors.grey.shade300,
                                blurRadius: 10.r,
                                offset: Offset(0, 10.h),
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                    EmojiContainer(
                      emoji: AnimatedEmoji(
                        AnimatedEmojis.slightlyHappy,
                        size: 40.w,
                      ),
                      number: "5",
                      onTap: () {
                        wellnessController.recordMood(5);

                        Get.showSnackbar(
                          GetSnackBar(
                            messageText: Text(
                             "You are feeling neutral",
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            titleText: Text(
                              "Mood recorded",
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            duration: Duration(seconds: 1),
                            backgroundColor: Colors.transparent,
                            snackPosition: SnackPosition.TOP,
                            margin: EdgeInsets.all(10.w),
                            borderRadius: 10.r,
                            borderColor: Colors.grey.shade300,
                            borderWidth: 1.w,
                            padding: EdgeInsets.all(10.w),
                            boxShadows: [
                              BoxShadow(
                                color: Colors.grey.shade300,
                                blurRadius: 10.r,
                                offset: Offset(0, 10.h),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    EmojiContainer(
                      emoji: AnimatedEmoji(AnimatedEmojis.blush, size: 40.w),
                      number: "7",
                      onTap: () {
                        wellnessController.recordMood(7);

                        Get.showSnackbar(
                          GetSnackBar(
                            messageText: Text(
                             "You looks happy",
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            titleText: Text(
                              "Mood recorded",
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            duration: Duration(seconds: 1),
                            backgroundColor: Colors.transparent,
                            snackPosition: SnackPosition.TOP,
                            margin: EdgeInsets.all(10.w),
                            borderRadius: 10.r,
                            borderColor: Colors.grey.shade300,
                            borderWidth: 1.w,
                            padding: EdgeInsets.all(10.w),
                            boxShadows: [
                              BoxShadow(
                                color: Colors.grey.shade300,
                                blurRadius: 10.r,
                                offset: Offset(0, 10.h),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    EmojiContainer(
                      emoji: AnimatedEmoji(
                        AnimatedEmojis.smileWithBigEyes,
                        size: 40.w,
                      ),
                      number: "10",
                      onTap: () {
                        wellnessController.recordMood(10);

                        Get.showSnackbar(
                          GetSnackBar(
                            // title: "Mood recorded",
                            // message: "You are feeling happy",
                            messageText: Text(
                              "You are feeling happy",
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            titleText: Text(
                              "Mood recorded",
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            duration: Duration(seconds: 1),
                            backgroundColor: Colors.transparent,
                            snackPosition: SnackPosition.TOP,
                            margin: EdgeInsets.all(10.w),
                            borderRadius: 10.r,
                            borderColor: Colors.grey.shade300,
                            borderWidth: 1.w,
                            padding: EdgeInsets.all(10.w),
                            boxShadows: [
                              BoxShadow(
                                color: Colors.grey.shade300,
                                blurRadius: 10.r,
                                offset: Offset(0, 10.h),
                              ),
                            ],
                          ),
                        );
                      },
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
                    SizedBox(height: 200.h, child: MoodChart()),
                    SizedBox(height: 10.h),
                    Obx(() {
                      final avg = wellnessController.averageMood;
                      final trend = wellnessController.trendLabel;
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Average Mood: ${avg.toStringAsFixed(1)}",
                            style: TextStyle(fontSize: 16.sp),
                          ),
                          Text(
                            "Trend: $trend",
                            style: TextStyle(fontSize: 16.sp),
                          ),
                        ],
                      );
                    }),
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
                          healthValue: healthController.totalSteps,
                          healthGradient: const LinearGradient(
                            colors: [Color(0xFFC084FC), Color(0xFF9333EA)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          healthIcon: FontAwesomeIcons.walking,
                        ),
                      ),

                      SizedBox(width: 12.w),
                      Expanded(
                        child: healthDataOption(
                          label: "Calories",
                          healthValue: healthController.totalActiveEnergyKcal,
                          healthGradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFFFB923C), Color(0xFFEA580C)],
                          ),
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
                          healthValue: healthController.latestHeartValue,
                          healthGradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFFF472B6), Color(0xFFE11D48)],
                          ),
                          healthIcon: FontAwesomeIcons.heartPulse,
                        ),
                      ),

                      SizedBox(width: 12.w),
                      Expanded(
                        child: healthDataOption(
                          label: "Sleep",
                          healthValue: healthController.totalSleepMinutes,
                          healthGradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFF60A5FA), Color(0xFF2563EB)],
                          ),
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
                          healthValue: healthController.totalDistanceInMeter,
                          healthGradient: const LinearGradient(
                            colors: [Color(0xFF34D399), Color(0xFF0D9488)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          healthIcon: Icons.directions_run,
                        ),
                      ),

                      SizedBox(width: 12.w),
                      Expanded(
                        child: healthDataOption(
                          label: "Blood Oxygen",
                          healthValue: healthController.latestBloodOxygen,
                          healthGradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFFF87171), Color(0xFFDC2626)],
                          ),
                          healthIcon: FontAwesomeIcons.droplet,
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
