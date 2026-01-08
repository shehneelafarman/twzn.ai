import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'dart:async';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:watchapp/core/bindings/initial_binding.dart';
import 'package:watchapp/core/routes/routes.dart';
import 'package:flutter/widgets.dart';

import 'dart:ui';

void main() {
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp();

     await dotenv.load(fileName: ".env");

    FlutterError.onError = (FlutterErrorDetails details) {
      FlutterError.presentError(details);
      if (kReleaseMode) {
        debugPrint('Flutter Error: ${details.exception}');
      }
    };

    PlatformDispatcher.instance.onError = (error, stack) {
      debugPrint('Platform Error: $error');
      return true;
    };

    runApp(const MyApp());
  }, (error, stack) {
    debugPrint('Zone Error: $error');
    debugPrint('Stack: $stack');
  });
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
          initialRoute: Routes.dashboard,
          getPages: AppPages.pages,
          // Add error widget for better debugging
          builder: (context, widget) {
            ErrorWidget.builder = (FlutterErrorDetails errorDetails) {
              if (kDebugMode) {
                return ErrorWidget(errorDetails.exception);
              }
              // In release mode, show a user-friendly error
              return Scaffold(
                body: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline, size: 64, color: Colors.red),
                      const SizedBox(height: 16),
                      const Text(
                        'Something went wrong',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Please restart the app',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              );
            };
            return widget ?? const SizedBox();
          },
        );
      },
    );
  }
}
