import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/widgets/sync_card.dart';

class DeviceSyncScreen extends StatelessWidget {
  DeviceSyncScreen({super.key});

  final ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: themeController.background,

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

      body: Padding(
        padding: EdgeInsets.only(right: 16.w, left: 16.w, bottom: 16.h, top: 0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Device Sync',
                style: AppTextStyles.title.copyWith(
                  color: themeController.text,
                ),
              ),
              Text(
                'Manage connected health devices',
                style: AppTextStyles.caption.copyWith(
                  color: themeController.textSecondary,
                ),
              ),
              SizedBox(height: 24.h),

              // Sync All devices card
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                color: themeController.surface,
                elevation: 2,
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "3/10",
                                style: AppTextStyles.subtitle.copyWith(
                                  color: themeController.text,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                "Connected",
                                style: AppTextStyles.caption.copyWith(
                                  color: themeController.textSecondary,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "1,515",
                                style: AppTextStyles.subtitle.copyWith(
                                  color: themeController.text,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                "Data Points",
                                style: AppTextStyles.caption.copyWith(
                                  color: themeController.textSecondary,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "100%",
                                style: AppTextStyles.subtitle.copyWith(
                                  color: themeController.text,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                "Success Rate",
                                style: AppTextStyles.caption.copyWith(
                                  color: themeController.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 12.h),
                      SizedBox(
                        width: double.infinity,
                        height: 48.h,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: themeController.primary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            elevation: 2,
                          ),
                          child: Text(
                            "Sync All Devices",
                            style: AppTextStyles.bodySemibold.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 18.h),

              Text(
                "Connected Devices",
                style: AppTextStyles.subtitle.copyWith(
                  color: themeController.text,
                ),
              ),

              SizedBox(height: 5.h),

              // SyncCard
              SyncCard(
                icon: Icons.favorite,
                title: "Apple Health",
                description: "Heart rate, HRV, sleep, steps, active",
                status: "Connected",
                lastSync: "Just now",
                dataPoints: "907",
                frequency: "hourly",
                onSync: () {},
              ),

              SizedBox(height: 5.h),

              // SyncCard
              SyncCard(
                icon: Icons.watch,
                title: "Whoop",
                description: "Recovery, strain, sleep stages, HRV",
                status: "Not Connected",
                lastSync: "Never",
                dataPoints: "0",
                frequency: "manual",
                onSync: () {},
              ),

              SizedBox(height: 5.h),

              // SyncCard
              SyncCard(
                icon: Icons.diamond,
                title: "Oura Ring",
                description: "Readiness, sleep quality, temperature trends",
                status: "Not Connected",
                lastSync: "Never",
                dataPoints: "0",
                frequency: "manual",
                onSync: () {},
              ),

              SizedBox(height: 5.h),

              // SyncCard
              SyncCard(
                icon: Icons.watch,
                title: "Fitbit",
                description: "Activity, heart rate, weight, sleep",
                status: "Not Connected",
                lastSync: "Never",
                dataPoints: "0",
                frequency: "manual",
                onSync: () {},
              ),

              SizedBox(height: 5.h),

              // SyncCard
              SyncCard(
                icon: Icons.balance,
                title: "InBody",
                description: "Bosy composition, muscle mass, body fat",
                status: " Not Connected",
                lastSync: "Never",
                dataPoints: "0",
                frequency: "manual",
                onSync: () {},
              ),

              SizedBox(height: 5.h),

              // SyncCard
              SyncCard(
                icon: Icons.balance,
                title: "Withings Scale",
                description: "Weight, fat mass, muscle mass, BMI",
                status: " Not Connected",
                lastSync: "Never",
                dataPoints: "0",
                frequency: "manual",
                onSync: () {},
              ),

              SizedBox(height: 5.h),

              // SyncCard
              SyncCard(
                icon: Icons.bloodtype,
                title: "Dexcom CGM",
                description: "Continue glucose monitoring",
                status: " Not Connected",
                lastSync: "Never",
                dataPoints: "0",
                frequency: "manual",
                onSync: () {},
              ),

              SizedBox(height: 5.h),

              // SyncCard
              SyncCard(
                icon: Icons.bloodtype,
                title: "Freestyle Libre",
                description: "Flash glucose monitoring",
                status: " Not Connected",
                lastSync: "Never",
                dataPoints: "0",
                frequency: "manual",
                onSync: () {},
              ),

              SizedBox(height: 5.h),

              // SyncCard
              SyncCard(
                icon: FontAwesomeIcons.appleWhole,
                title: "Nutritionix",
                description: "Food database and nutrition tracking",
                status: "Connected",
                lastSync: "Just now",
                dataPoints: "471",
                frequency: "manual",
                onSync: () {},
              ),

              SizedBox(height: 5.h),

              // SyncCard
              SyncCard(
                icon: Icons.camera_alt,
                title: "Face++",
                description: "Facial analysis and measurements",
                status: "Connected",
                lastSync: "Just now",
                dataPoints: "984",
                frequency: "manual",
                onSync: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
