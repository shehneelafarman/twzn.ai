import 'package:get/get.dart';
import 'package:watchapp/modules/dashboard_module/views/dashboard_screen.dart';

class Routes {
     static const dashboard = '/dashboard';
}

class AppPages {
  static final pages = [
    GetPage(name: Routes.dashboard, page: () => DashboardScreen())
  ];
}