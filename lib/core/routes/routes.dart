import 'package:get/get.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/auth_module/views/login_screen.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/auth_module/views/signup_screen.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/auth_module/views/splash_screen.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/profile_module/views/profile_screen.dart';
import 'package:watchapp/modules/dashboard_module/views/dashboard_screen.dart';

class Routes {
  static const splash = '/';
  static const login = '/login';
  static const signup = '/signup';
  static const dashboard = '/dashboard';
  static const profileScreen = '/profileScreen';
}

class AppPages {
  static final pages = [
    GetPage(name: Routes.splash, page: () => SplashScreen()),
    GetPage(name: Routes.login, page: () => LoginScreen()),
    GetPage(name: Routes.signup, page: () => SignupScreen()),
    GetPage(name: Routes.dashboard, page: () => DashboardScreen()),
    GetPage(name: Routes.profileScreen, page: () => ProfileScreen()),
  ];
}
