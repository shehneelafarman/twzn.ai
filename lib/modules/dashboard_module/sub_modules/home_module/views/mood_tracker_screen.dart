import 'package:animated_emoji/emoji.dart';
import 'package:animated_emoji/emojis.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/controllers/mood_tracker_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/widgets/emoji_container.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/widgets/recent_mood_entry_card.dart';

class MoodTrackerScreen extends StatelessWidget {
  MoodTrackerScreen({super.key});

  final ThemeController themeController = Get.find();
  final MoodTrackerController moodTrackerCtrl = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: themeController.background,
      // App bar
      appBar: AppBar(
        backgroundColor: themeController.background,
        automaticallyImplyLeading: false,
        toolbarHeight: 100.h, // increase AppBar height
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 10.h),
            TextButton(
              onPressed: () {
                Get.back();
              },
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Row(
                children: [
                  Icon(Icons.arrow_back, color: themeController.primary),
                  SizedBox(width: 4.w),
                  Text(
                    'Back',
                    style: AppTextStyles.body.copyWith(
                      color: themeController.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // body section
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                "Mood Tracker",
                style: AppTextStyles.title.copyWith(
                  color: themeController.text,
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                "How are you feeling today?",
                style: AppTextStyles.body.copyWith(
                  color: themeController.textSecondary,
                ),
              ),

              SizedBox(height: 24.h),

              Container(
                padding: EdgeInsets.symmetric(vertical: 20.w, horizontal: 16.h),
                decoration: BoxDecoration(
                  color: themeController.surface,
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 12,
                      spreadRadius: 2,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        EmojiContainer(
                          emoji: AnimatedEmoji(AnimatedEmojis.sad, size: 40.w),
                          value: "Very Bad",
                          onTap: () {
                            moodTrackerCtrl.recordMood(1);
                          },
                        ),
                        EmojiContainer(
                          emoji: AnimatedEmoji(
                            AnimatedEmojis.slightlyFrowning,
                            size: 40.w,
                          ),
                          value: "Bad",
                          onTap: () {
                            moodTrackerCtrl.recordMood(3);
                          },
                        ),
                        EmojiContainer(
                          emoji: AnimatedEmoji(
                            AnimatedEmojis.slightlyHappy,
                            size: 40.w,
                          ),
                          value: "Neutral",
                          onTap: () {
                            moodTrackerCtrl.recordMood(5);
                          },
                        ),
                        EmojiContainer(
                          emoji: AnimatedEmoji(
                            AnimatedEmojis.blush,
                            size: 40.w,
                          ),
                          value: "Good",
                          onTap: () {
                            moodTrackerCtrl.recordMood(7);
                          },
                        ),
                        EmojiContainer(
                          emoji: AnimatedEmoji(
                            AnimatedEmojis.smileWithBigEyes,
                            size: 40.w,
                          ),
                          value: "Very Good",
                          onTap: () {
                            moodTrackerCtrl.recordMood(10);
                          },
                        ),
                      ],
                    ),
                    SizedBox(height: 24.h),

                    Text(
                      "Notes (optional)",
                      style: AppTextStyles.bodySemibold.copyWith(
                        color: themeController.text,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    TextField(
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: "Any side effects or feelings to note?",
                        hintStyle: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.grey.shade500,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            12.r,
                          ), // Rounded corners
                          borderSide: BorderSide(
                            color: Colors
                                .grey
                                .shade400, // Border color when not focused
                            width: 1.w, // Border thickness
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          borderSide: BorderSide(
                            color: AppColors
                                .darkPrimary, // Border color when focused
                            // width: 1.5.w, // Slightly thicker on focus
                          ),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 12.h,
                          horizontal: 16.w,
                        ),
                      ),
                      style: TextStyle(fontSize: 16.sp, color: Colors.black),
                    ),
                    SizedBox(height: 24.h),
                    Obx(
                      () => SizedBox(
                        width: double.infinity,
                        height: 50.h,
                        child: ElevatedButton(
                          onPressed: moodTrackerCtrl.selectedMood.value == 0
                              ? null
                              : () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.darkPrimary,
                            foregroundColor:
                                AppColors.darkText, // Enabled colors
                            disabledBackgroundColor: AppColors.darkPrimary
                                .withOpacity(0.4),
                            disabledForegroundColor: AppColors.darkPrimary
                                .withOpacity(0.4), // Disabled colors
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14.r),
                            ),
                          ),
                          child: Text("Save Mood Entry"),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
              Text(
                "Recent Entries",
                style: AppTextStyles.bodySemibold.copyWith(
                  color: themeController.text,
                ),
              ),
              SizedBox(height: 5.h),
              RecentMoodEntryCard(
                animatedEmoji: AnimatedEmoji(AnimatedEmojis.blush, size: 40.w),
                title: "Today",
                subtitle: "Feeling energetic after morning walk",
              ),
              RecentMoodEntryCard(
                animatedEmoji: AnimatedEmoji(
                  AnimatedEmojis.slightlyHappy,
                  size: 40.w,
                ),
                title: "Yesterday",
                subtitle: "Mild Nausea after injection",
              ),
              RecentMoodEntryCard(
                animatedEmoji: AnimatedEmoji(
                  AnimatedEmojis.smileWithBigEyes,
                  size: 40.w,
                ),
                title: "Dec 20",
                subtitle: "Great day, no side effects",
              ),
              RecentMoodEntryCard(
                animatedEmoji: AnimatedEmoji(
                  AnimatedEmojis.slightlyFrowning,
                  size: 40.w,
                ),
                title: "Dec 19",
                subtitle: "Stomach discomfort",
              ),
              SizedBox(height: 50.h),
            ],
          ),
        ),
      ),
    );
  }
}
