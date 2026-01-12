import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/core/app_text/app_text_styles.dart';
import 'package:watchapp/modules/dashboard_module/controller/theme_controller.dart';
import '../controllers/prescriptions_controller.dart';
import 'request_prescription_screen.dart';
import '../widgets/prescription_card.dart';

class PrescriptionsScreen extends StatelessWidget {
  const PrescriptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();
    final PrescriptionsController controller = Get.put(
      PrescriptionsController(),
    );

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
                Tab(
                  child: Center(
                    child: Text('Requests (${controller.requestsList.length})'),
                  ),
                ),
                Tab(
                  child: Center(
                    child: Text('History (${controller.historyList.length})'),
                  ),
                ),
              ],
              isScrollable: false,
            ),
          ),
          body: TabBarView(
            children: [
              // Requests Tab
              Stack(
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      16.r,
                      16.r,
                      16.r,
                      70.h,
                    ), // bottom padding for button
                    child: controller.isLoading.value
                        ? Center(child: CircularProgressIndicator())
                        : controller.requestsList.isEmpty
                        ? Center(
                            child: Text(
                              'No Prescription Requests',
                              style: TextStyle(color: themeController.text),
                            ),
                          )
                        : ListView.builder(
                            itemCount: controller.requestsList.length,
                            itemBuilder: (context, index) {
                              final item = controller.requestsList[index];
                              return PrescriptionCard(item: item);
                            },
                          ),
                  ),
                  // Button inside Requests tab
                  Positioned(
                    left: 16.r,
                    right: 16.r,
                    bottom: 16.h,
                    child: ElevatedButton(
                      onPressed: () {
                        Get.to(() => RequestPrescriptionScreen());
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.darkPrimary,
                        minimumSize: Size(100.w, 50.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                      child: Text(
                        'Request Prescription',
                        style: TextStyle(
                          color: themeController.background,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // History Tab
              Padding(
                padding: EdgeInsets.fromLTRB(16.r, 16.r, 16.r, 16.r),
                child: controller.isLoading.value
                    ? Center(child: CircularProgressIndicator())
                    : controller.historyList.isEmpty
                    ? Center(
                        child: Text(
                          'No Prescription History',
                          style: TextStyle(color: themeController.text),
                        ),
                      )
                    : ListView.builder(
                        itemCount: controller.historyList.length,
                        itemBuilder: (context, index) {
                          final item = controller.historyList[index];
                          return PrescriptionCard(item: item);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
