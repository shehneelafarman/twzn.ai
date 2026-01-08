import 'package:get/get.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/auth_module/views/login_screen.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/auth_module/views/signup_screen.dart';
import 'package:watchapp/modules/dashboard_module/views/dashboard_screen.dart';

class Routes {
     static const dashboard = '/dashboard';
     static const login = '/login';
     static const signup = '/signup';
}

class AppPages {
  static final pages = [
    GetPage(name: Routes.login, page: () => LoginScreen()),
    GetPage(name: Routes.signup, page: () => SignupScreen()),
    GetPage(name: Routes.dashboard, page: () => DashboardScreen())
  ];
}