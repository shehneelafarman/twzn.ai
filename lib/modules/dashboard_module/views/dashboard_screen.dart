import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:watchapp/modules/dashboard_module/controller/dashboard_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/workouts_modules/views/workouts_screen.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/nutrition_module/views/nutrition_screen.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/wellness_module/views/wellness_screen.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/community_module/views/community_screen.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/care_team_module/views/careteam_screen.dart';
import 'package:watchapp/modules/health_module/controller/health_controller.dart';
import 'package:watchapp/modules/health_module/service/health_service.dart';
import 'package:url_launcher/url_launcher.dart';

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

    healthController.timer = Timer.periodic(const Duration(seconds: 10), (timer) async {
      // Only fetch if permissions are likely granted (avoid spam)
      try {
        await service.fetchTodaySummary();
      } catch (e) {
        log('DASHBOARD: Periodic health check error: $e');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        body: dashboardController.screens[dashboardController.currentIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.white,
          currentIndex: dashboardController.currentIndex.value,
          onTap: dashboardController.changeTab,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: TextStyle(fontSize: 13.sp),
          unselectedLabelStyle: TextStyle(fontSize: 13.sp),
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.fitness_center), label: "Workouts"),
            BottomNavigationBarItem(icon: FaIcon(FontAwesomeIcons.appleWhole), label: "Nutrition"),
            BottomNavigationBarItem(icon: Icon(Icons.self_improvement), label: "Wellness"),
            BottomNavigationBarItem(icon: Icon(Icons.group), label: "Community"),
            BottomNavigationBarItem(icon: Icon(Icons.medical_services), label: "Care Team"),
          ],
        ),
      );
    });
  }
}
