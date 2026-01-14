import 'package:animated_emoji/emoji.dart';
import 'package:animated_emoji/emojis.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/controllers/mood_tracker_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/widgets/emoji_container.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/widgets/recent_mood_entry_card.dart';

class MoodTrackerScreen extends StatelessWidget {
  MoodTrackerScreen({super.key});

  final ThemeController themeController = Get.find();
  final MoodTrackerController moodTrackerCtrl = Get.put(
    MoodTrackerController(),
  );

  @override
  Widget build(BuildContext context) {
    moodTrackerCtrl.resetMood();
    return Scaffold(
      backgroundColor: themeController.background,
      appBar: AppBar(
        backgroundColor: themeController.background,
        automaticallyImplyLeading: false,
        toolbarHeight: 100.h,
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

              // Mood Selector & Notes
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
                    // Emoji Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        EmojiContainer(
                          emoji: AnimatedEmoji(AnimatedEmojis.sad, size: 40.w),
                          value: "Very Bad",
                          onTap: () => moodTrackerCtrl.selectMood(1),
                        ),
                        EmojiContainer(
                          emoji: AnimatedEmoji(
                            AnimatedEmojis.slightlyFrowning,
                            size: 40.w,
                          ),
                          value: "Bad",
                          onTap: () => moodTrackerCtrl.selectMood(3),
                        ),
                        EmojiContainer(
                          emoji: AnimatedEmoji(
                            AnimatedEmojis.slightlyHappy,
                            size: 40.w,
                          ),
                          value: "Neutral",
                          onTap: () => moodTrackerCtrl.selectMood(5),
                        ),
                        EmojiContainer(
                          emoji: AnimatedEmoji(
                            AnimatedEmojis.blush,
                            size: 40.w,
                          ),
                          value: "Good",
                          onTap: () => moodTrackerCtrl.selectMood(7),
                        ),
                        EmojiContainer(
                          emoji: AnimatedEmoji(
                            AnimatedEmojis.smileWithBigEyes,
                            size: 40.w,
                          ),
                          value: "Very Good",
                          onTap: () => moodTrackerCtrl.selectMood(10),
                        ),
                      ],
                    ),
                    SizedBox(height: 24.h),

                    // Notes
                    Text(
                      "Notes (optional)",
                      style: AppTextStyles.bodySemibold.copyWith(
                        color: themeController.text,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    TextField(
                      maxLines: 3,
                      controller: moodTrackerCtrl.notesController,
                      decoration: InputDecoration(
                        hintText: "Any side effects or feelings to note?",
                        hintStyle: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.grey.shade500,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          borderSide: BorderSide(
                            color: Colors.grey.shade400,
                            width: 1.w,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          borderSide: BorderSide(color: AppColors.darkPrimary),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 12.h,
                          horizontal: 16.w,
                        ),
                      ),
                      style: TextStyle(fontSize: 16.sp, color: Colors.black),
                    ),
                    SizedBox(height: 24.h),

                    // Save Button
                    Obx(
                      () => SizedBox(
                        width: double.infinity,
                        height: 50.h,
                        child: ElevatedButton(
                          onPressed: moodTrackerCtrl.selectedMood.value == 0
                              ? null
                              : () async {
                                  // Dismiss the keyboard
                                  FocusScope.of(context).unfocus();

                                  // Save mood
                                  await moodTrackerCtrl.saveMood();
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.darkPrimary,
                            foregroundColor: AppColors.darkText,
                            disabledBackgroundColor: AppColors.darkPrimary
                                .withOpacity(0.4),
                            disabledForegroundColor: AppColors.darkPrimary
                                .withOpacity(0.4),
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

              // Recent Entries
              Text(
                "Recent Entries",
                style: AppTextStyles.bodySemibold.copyWith(
                  color: themeController.text,
                ),
              ),
              SizedBox(height: 5.h),

              Obx(
                () => Column(
                  children: moodTrackerCtrl.recentEntries.map((entry) {
                    final now = DateTime.now();
                    final difference = now.difference(entry.timestamp).inDays;

                    String title;
                    if (difference == 0) {
                      title = "Today";
                    } else if (difference == 1) {
                      title = "Yesterday";
                    } else {
                      final months = [
                        'Jan',
                        'Feb',
                        'Mar',
                        'Apr',
                        'May',
                        'Jun',
                        'Jul',
                        'Aug',
                        'Sep',
                        'Oct',
                        'Nov',
                        'Dec',
                      ];

                      title =
                          " ${months[entry.timestamp.month - 1]} ${entry.timestamp.day}";
                    }

                    final emoji = () {
                      switch (entry.mood) {
                        case 1:
                          return AnimatedEmojis.sad;
                        case 3:
                          return AnimatedEmojis.slightlyFrowning;
                        case 5:
                          return AnimatedEmojis.slightlyHappy;
                        case 7:
                          return AnimatedEmojis.blush;
                        case 10:
                          return AnimatedEmojis.smileWithBigEyes;
                        default:
                          return AnimatedEmojis.slightlyHappy;
                      }
                    }();

                    return RecentMoodEntryCard(
                      animatedEmoji: AnimatedEmoji(emoji, size: 40.w),
                      title: title,
                      subtitle: entry.notes.isNotEmpty ? entry.notes : '',
                    );
                  }).toList(),
                ),
              ),

              SizedBox(height: 50.h),
            ],
          ),
        ),
      ),
    );
  }
}
