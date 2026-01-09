import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:watchapp/core/app_colors/app_colors.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/auth_module/controllers/splash_controller.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});
  final SplashController controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("TAWAZAN.AI", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.sp),),
            const SizedBox(height: 20),
            const CircularProgressIndicator(
              color: AppColors.darkTextSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
