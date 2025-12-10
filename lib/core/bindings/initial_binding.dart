import 'package:get/get.dart';
import 'package:watchapp/modules/dashboard_module/controller/dashboard_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(() => DashboardController());
  }
  
}