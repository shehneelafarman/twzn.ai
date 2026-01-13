import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/auth_module/controllers/auth_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/views/device_sync_screen.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/views/medication_schedule.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/views/notifications_screen.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/widgets/custom_listTile_widget.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/widgets/profile_data_widget.dart';
import 'personal_details_screen.dart';
import 'prescriptions_screen.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  // Controllers
  final ThemeController themeController = Get.find();
  final AuthController authCtrl = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        backgroundColor: themeController.background,

        // AppBar
        appBar: AppBar(
          backgroundColor: themeController.background,
          automaticallyImplyLeading: false,
          title: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Profile',
              style: AppTextStyles.title.copyWith(color: themeController.text),
            ),
          ),
          actions: [
            IconButton(
              icon: Icon(
                themeController.isDarkMode.value
                    ? Icons.dark_mode
                    : Icons.light_mode,
                color: themeController.text,
              ),
              onPressed: () => themeController.toggleTheme(),
            ),
          ],
        ),

        body: Padding(
          padding: EdgeInsets.all(20.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ////////// Profile Section //////////
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 25.h,
                  ),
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
                  child: Obx(() {
                    // Use AuthController's userModel
                    final user = authCtrl.userModel.value;

                    // Get first letter for avatar
                    String avatarLetter = 'U';
                    String nameText = 'User';
                    String emailText = 'user@example.com';

                    if (user != null) {
                      if (user.firstName.isNotEmpty) {
                        avatarLetter = user.firstName[0].toUpperCase();
                        nameText = user.firstName;
                      }
                      if (user.email.isNotEmpty) {
                        emailText = user.email;
                      }
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 36.r,
                          backgroundColor: AppColors.lightPrimary,
                          child: Text(
                            avatarLetter,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(height: 14.h),
                        Text(
                          nameText,
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w500,
                            color: themeController.text,
                          ),
                        ),
                        Text(
                          emailText,
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: themeController.textSecondary,
                          ),
                        ),
                        SizedBox(height: 12.h),
                        Divider(
                          color: themeController.text,
                          thickness: 1,
                          indent: 10.w,
                          endIndent: 10.w,
                        ),
                        SizedBox(height: 12.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ProfileDataWidget(text: "45", subText: "Days"),
                            ProfileDataWidget(
                              text: "-5.2kg",
                              subText: "Progress",
                            ),
                            ProfileDataWidget(
                              text: "92%",
                              subText: "Adherence",
                            ),
                          ],
                        ),
                      ],
                    );
                  }),
                ),

                SizedBox(height: 24.h),

                ////////// Personal Section //////////
                _buildSectionTitle("PERSONAL"),
                SizedBox(height: 12.h),
                _buildContainer([
                  CustomListTileWidget(
                    leadingIcon: Icons.person,
                    text: "Personal Details",
                    onPressed: () => Get.to(() => PersonalDetailsScreen()),
                  ),
                  Divider(color: themeController.text, thickness: 1, height: 1),
                  CustomListTileWidget(
                    leadingIcon: Icons.description,
                    text: "Prescriptions",
                    onPressed: () => Get.to(() => PrescriptionsScreen()),
                  ),
                ]),

                SizedBox(height: 24.h),

                ////////// Treatment Section //////////
                _buildSectionTitle("TREATMENT"),
                SizedBox(height: 12.h),
                _buildContainer([
                  CustomListTileWidget(
                    leadingIcon: Icons.medical_services,
                    text: "Medication Schedule",
                    onPressed: () {
                      Get.to(() => MedicationSchedule());
                    },
                  ),
                  Divider(color: themeController.text, thickness: 1, height: 1),
                  CustomListTileWidget(
                    leadingIcon: Icons.timeline,
                    text: "Treatment Timeline",
                    onPressed: () {},
                  ),
                  Divider(color: themeController.text, thickness: 1, height: 1),
                  CustomListTileWidget(
                    leadingIcon: Icons.report,
                    text: "Side Effects Log",
                    onPressed: () {},
                  ),
                ]),

                SizedBox(height: 24.h),

                ////////// App Settings Section //////////
                _buildSectionTitle("APP SETTINGS"),
                SizedBox(height: 12.h),
                _buildContainer([
                  CustomListTileWidget(
                    leadingIcon: Icons.notifications,
                    text: "Notifications",
                    onPressed: () {
                      Get.to(() => NotificationsScreen());
                    },
                  ),
                  Divider(color: themeController.text, thickness: 1, height: 1),
                  CustomListTileWidget(
                    leadingIcon: Icons.sync,
                    text: "Device Sync",
                    onPressed: () {
                      Get.to(() => DeviceSyncScreen());
                    },
                  ),
                  Divider(color: themeController.text, thickness: 1, height: 1),
                  CustomListTileWidget(
                    leadingIcon: Icons.lock,
                    text: "Data & Privacy",
                    onPressed: () {},
                  ),
                  Divider(color: themeController.text, thickness: 1, height: 1),
                  CustomListTileWidget(
                    leadingIcon: Icons.favorite,
                    text: "Apple Health Sync",
                    onPressed: () {},
                  ),
                ]),

                SizedBox(height: 24.h),

                ////////// Resources Section //////////
                _buildSectionTitle("RESOURCES"),
                SizedBox(height: 12.h),
                _buildContainer([
                  CustomListTileWidget(
                    leadingIcon: Icons.menu_book,
                    text: "Educational Guides",
                    onPressed: () {},
                  ),
                  Divider(color: themeController.text, thickness: 1, height: 1),
                  CustomListTileWidget(
                    leadingIcon: Icons.restaurant_menu,
                    text: "Nutritional Guidelines",
                    onPressed: () {},
                  ),
                  Divider(color: themeController.text, thickness: 1, height: 1),
                  CustomListTileWidget(
                    leadingIcon: Icons.fitness_center,
                    text: "Exercise Programs",
                    onPressed: () {},
                  ),
                ]),

                SizedBox(height: 24.h),

                ////////// Logout Section //////////
                Center(
                  child: Column(
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          Get.defaultDialog(
                            title: "Logout",
                            titleStyle: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                            middleText: "Are you sure you want to logout?",
                            middleTextStyle: TextStyle(
                              fontSize: 14.sp,
                              color: Colors.black87,
                            ),
                            backgroundColor: Colors.white,
                            radius: 12,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 20.w,
                              vertical: 10.h,
                            ),
                            cancel: ElevatedButton(
                              onPressed: () {
                                Get.back(); // close dialog
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.grey.shade400,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                minimumSize: Size(100.w, 40.h),
                              ),
                              child: Text(
                                "Cancel",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            confirm: ElevatedButton(
                              onPressed: () {
                                authCtrl.logout(); // call logout
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.error,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                minimumSize: Size(100.w, 40.h),
                              ),
                              child: Text(
                                "Logout",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.error.withOpacity(0.1),
                          minimumSize: Size(double.infinity, 55.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          'Logout',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.error,
                          ),
                        ),
                      ),

                      SizedBox(height: 22.h),
                      Text(
                        'Version 1.0.0',
                        style: TextStyle(
                          fontSize: 10.sp,
                          color: themeController.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 100.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Helper to build section title
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 13.sp,
        fontWeight: FontWeight.w500,
        color: themeController.textSecondary,
      ),
    );
  }

  // Helper to build container with rounded background
  Widget _buildContainer(List<Widget> children) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: themeController.surface,
        borderRadius: BorderRadius.circular(12.r),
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
        children: children,
      ),
    );
  }
}
