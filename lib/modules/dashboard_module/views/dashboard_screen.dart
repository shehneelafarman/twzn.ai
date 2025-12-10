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

class DashboardScreen extends StatelessWidget {
  DashboardScreen({super.key});

  final DashboardController navCtrl = Get.find<DashboardController>();

  final List<Widget> screens = const [
    WorkoutsScreen(),
    NutritionScreen(),
    WellnessScreen(),
    CommunityScreen(),
    CareTeamScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        body: screens[navCtrl.currentIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.white,
          currentIndex: navCtrl.currentIndex.value,
          onTap: navCtrl.changeTab,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: TextStyle(fontSize: 13.sp),
          unselectedLabelStyle: TextStyle(fontSize: 13.sp),
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.fitness_center),
              label: "Workouts",
            ),
            BottomNavigationBarItem(
              icon: FaIcon(FontAwesomeIcons.appleWhole),
              label: "Nutrition",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.self_improvement),
              label: "Wellness",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.group),
              label: "Community",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.medical_services),
              label: "Care Team",
            ),
          ],
        ),
      );
    });
  }
}
