import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';

class SyncCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String status;
  final String lastSync;
  final String dataPoints;
  final String frequency;
  final VoidCallback onSync;

  const SyncCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.status,
    required this.lastSync,
    required this.dataPoints,
    required this.frequency,
    required this.onSync,
  });

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      color: themeController.surface,
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon + Title + Description + Status
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, size: 28.sp, color: themeController.primary),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTextStyles.bodySemibold.copyWith(
                          color: themeController.text,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        description,
                        style: AppTextStyles.caption.copyWith(
                          color: themeController.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 8.w),

                GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: status.toLowerCase() == 'connected'
                          ? Colors.green
                          : Colors.grey,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      status,
                      style: AppTextStyles.caption.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                
              ],
            ),

            SizedBox(height: 12.h),
            Divider(color: themeController.textSecondary.withOpacity(0.3)),

            SizedBox(height: 12.h),
            // Row of labels and subtexts
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Last Sync",
                      style: AppTextStyles.caption.copyWith(
                        color: themeController.textSecondary,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      lastSync,
                      style: AppTextStyles.body.copyWith(
                        color: themeController.text,  fontWeight: FontWeight.bold
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Data Points",
                      style: AppTextStyles.caption.copyWith(
                        color: themeController.textSecondary,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      dataPoints,
                      style: AppTextStyles.body.copyWith(
                        color: themeController.text,  fontWeight: FontWeight.bold
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Frequency",
                      style: AppTextStyles.caption.copyWith(
                        color: themeController.textSecondary,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      frequency,
                      style: AppTextStyles.body.copyWith(
                        color: themeController.text, fontWeight: FontWeight.bold
                      ),
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: 12.h),
            Divider(color: themeController.textSecondary.withOpacity(0.3)),

            SizedBox(height: 12.h),
            // Sync Now button
            SizedBox(
              width: double.infinity,
              height: 48.h,
              child: ElevatedButton(
                onPressed: onSync,
                style: ElevatedButton.styleFrom(
                  backgroundColor: themeController.primary.withOpacity(0.1),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  "Sync Now",
                  style: AppTextStyles.bodySemibold.copyWith(
                    color: themeController.primary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
