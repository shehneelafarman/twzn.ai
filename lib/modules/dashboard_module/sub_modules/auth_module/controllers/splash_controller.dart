import 'package:get/get.dart';
import 'package:watchapp/core/routes/routes.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/auth_module/controllers/auth_controller.dart';

class SplashController extends GetxController {
  final AuthController authController = Get.find<AuthController>();

  @override
  void onReady() {
    super.onReady();
    _decideInitialScreen();
  }

  void _decideInitialScreen() async {
    // Wait 2 seconds for splash effect
    await Future.delayed(const Duration(seconds: 2));

    if (authController.firebaseUser.value == null) {
      // User not logged in
      Get.offAllNamed(Routes.login);
    } else {
      // User logged in, fetch user details
      await authController.fetchUser();
      Get.offAllNamed(Routes.dashboard);
    }
  }
}
