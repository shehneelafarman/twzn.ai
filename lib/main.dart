import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:watchapp/core/bindings/initial_binding.dart';
import 'package:watchapp/core/routes/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(440, 956),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'WatchApp Dashboard',
          initialBinding: InitialBinding(),     
          initialRoute: Routes.dashboard,        
          getPages: AppPages.pages, 
        );
      },
    );
  }
}
