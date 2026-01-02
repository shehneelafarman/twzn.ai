import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/views/request_prescription_screen.dart';

class PrescriptionsScreen extends StatelessWidget {
  const PrescriptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return DefaultTabController(
      length: 2,
      child: Obx(
        () => Scaffold(
          backgroundColor: themeController.background,
          appBar: AppBar(
            backgroundColor: themeController.background,
            automaticallyImplyLeading: false,
            title: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Prescriptions',
                style: AppTextStyles.title.copyWith(
                  color: themeController.text,
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(
                  Icons.close,
                  size: 24.r,
                  color: themeController.text,
                ),
                onPressed: () => Get.back(),
              ),
            ],
            bottom: TabBar(
              indicatorColor: Color(0xFF3B82F6),
              labelColor: Color(0xFF3B82F6),
              unselectedLabelColor: themeController.text,
              indicatorWeight: 2.h,
              tabs: [
                Tab(child: Center(child: Text('Requests (0)'))),
                Tab(child: Center(child: Text('History (0)'))),
              ],
              // Make tabs occupy equal width
              isScrollable: false,
            ),
          ),
          body: TabBarView(
            children: [
              Padding(
                padding: EdgeInsets.all(24.r),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      'No Prescription Requests',
                      style: TextStyle(color: themeController.text),
                    ),
                    SizedBox(height: 16.h),
                    ElevatedButton(
                      onPressed: () {
                        Get.to(() => RequestPrescriptionScreen());
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF3B82F6),
                        minimumSize: Size(180.w, 45.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                      child: Text(
                        'Request Prescription',
                        style: TextStyle(
                          color: themeController.background,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.all(24.r),
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Text(
                    'No Prescription History',
                    style: TextStyle(color: themeController.text),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
