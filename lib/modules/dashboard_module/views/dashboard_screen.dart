import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/modules/dashboard_module/controller/dashboard_controller.dart';
import 'package:watchapp/modules/health_module/controller/health_controller.dart';
import 'package:watchapp/modules/health_module/service/health_service.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final DashboardController dashboardController = Get.find<DashboardController>();
  final service = HealthService();
  final HealthController healthController = Get.find();

  @override
  void initState() {
    super.initState();
    dashboardController.healthDataInitialization(context);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await service.fetchTodaySummary();
      healthController.timer = Timer.periodic(const Duration(seconds: 10), (timer) async {
        // Only fetch if permissions are likely granted (avoid spam)
        try {
          await service.fetchTodaySummary();
        } catch (e) {
          log('DASHBOARD: Periodic health check error: $e');
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        body: dashboardController.screens[dashboardController.currentIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.grey[800],
          currentIndex: dashboardController.currentIndex.value,
          onTap: dashboardController.changeTab,
          selectedItemColor: AppColors.lightPrimary,
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: TextStyle(fontSize: 10.sp),
          unselectedLabelStyle: TextStyle(fontSize: 10.sp),
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Today"),
            BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Health"),
            BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Coach"),
            BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Reports"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          ],
        ),
      );
    });
  }
}
