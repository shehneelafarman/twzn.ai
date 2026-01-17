import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'dart:async';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:watchapp/core/bindings/initial_binding.dart';
import 'package:watchapp/core/routes/routes.dart';
import 'package:flutter/widgets.dart';
import 'package:watchapp/core/services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await GetStorage.init();

  tz.initializeTimeZones();
  final location = tz.getLocation('Asia/Karachi'); // set your device timezone
  tz.setLocalLocation(location);

  await NotificationService.init();
  await dotenv.load(fileName: ".env");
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
          title: 'TWZN.AI',
          initialBinding: InitialBinding(),
          initialRoute: Routes.splash,
          getPages: AppPages.pages,
        );
      },
    );
  }
}
