import 'dart:io';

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
import 'package:watchapp/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  if (Platform.isAndroid) {
    await Firebase.initializeApp();
  } else {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  }
  await GetStorage.init();

  tz.initializeTimeZones();
  // NOTE: iOS scheduled notifications are timezone-sensitive.
  // Configure via .env (example: TZ_LOCATION=Asia/Karachi). If omitted, defaults to Asia/Karachi.
  final tzName = dotenv.env['TZ_LOCATION'] ?? 'Asia/Karachi';
  try {
    final location = tz.getLocation(tzName);
    tz.setLocalLocation(location);
  } catch (e) {
    // Fallback to UTC if timezone name is invalid.
    tz.setLocalLocation(tz.getLocation('UTC'));
  }

  await NotificationService.init();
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
