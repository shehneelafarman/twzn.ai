import 'package:animated_emoji/emoji.dart';
import 'package:animated_emoji/emojis.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/wellness_module/models/mood_data.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/wellness_module/widgets/emoji_container.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/wellness_module/widgets/mood_chart.dart';

class WellnessScreen extends StatelessWidget {
  const WellnessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ///////////////////////////////////////////////////////////
    ///////////////////////////////////////////////////////////
    /////////////////Dummy data to show in chart///////////////
    List<MoodData> last30DaysMood = List.generate(
      30,
      (index) => MoodData(
        DateTime.now().subtract(Duration(days: 29 - index)),
        1 + (index % 10),
      ),
    );
    ///////////////////////////////////////////////////////////
    ///////////////////////////////////////////////////////////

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
                      emoji: AnimatedEmoji(
                        AnimatedEmojis.slightlyFrowning,
                        size: 40.w,
                      ),
                      number: "3",
                    ),
                    EmojiContainer(
                      emoji: AnimatedEmoji(
                        AnimatedEmojis.slightlyHappy,
                        size: 40.w,
                      ),
                      number: "5",
                    ),
                    EmojiContainer(
                      emoji: AnimatedEmoji(AnimatedEmojis.blush, size: 40.w),
                      number: "7",
                    ),
                    EmojiContainer(
                      emoji: AnimatedEmoji(
                        AnimatedEmojis.smileWithBigEyes,
                        size: 40.w,
                      ),
                      number: "10",
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20.h),

              Text(
                "Mood Trends (Last 30 Days)",
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w500),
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
                      child: MoodChart(moodData: last30DaysMood),
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Average Mood: 6.8",
                          style: TextStyle(fontSize: 16.sp),
                        ),
                        Text(
                          "Trend: Improving",
                          style: TextStyle(fontSize: 16.sp),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 25.h),

              Text(
                "Health Data",
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w500),
              ),

              SizedBox(height: 8.h),

              Column(
                children: [
                  // First row
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 20.w,
                            horizontal: 12.w,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade100,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              FaIcon(
                                FontAwesomeIcons.walking,
                                size: 28,
                                color: Colors.white,
                              ),
                              SizedBox(width: 10.w),
                              Column(
                                children: [
                                  Text(
                                    "Steps",
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(height: 5.h),
                                  Text(
                                    "8,432",
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 20.w,
                            horizontal: 12.w,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green.shade100,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              FaIcon(
                                FontAwesomeIcons.fireFlameCurved,
                                size: 28,
                                color: Colors.white,
                              ),
                              SizedBox(width: 10.w),
                              Column(
                                children: [
                                  Text(
                                    "Calories",
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(height: 5.h),
                                  Text(
                                    "1,256",
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 12.h),

                  // Second row
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 20.w,
                            horizontal: 12.w,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.orange.shade100,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              FaIcon(
                                FontAwesomeIcons.heartPulse,
                                size: 28,
                                color: Colors.white,
                              ),
                              SizedBox(width: 10.w),
                              Column(
                                children: [
                                  Text(
                                    "Heart Rate",
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(height: 5.h),
                                  Text(
                                    "72 bpm",
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 20.w,
                            horizontal: 12.w,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.purple.shade100,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              FaIcon(
                                FontAwesomeIcons.bed,
                                size: 28,
                                color: Colors.white,
                              ),
                              SizedBox(width: 10.w),
                              Column(
                                children: [
                                  Text(
                                    "Sleep",
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(height: 5.h),
                                  Text(
                                    "7h 45m",
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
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
