import 'package:get/get.dart';
import 'package:watchapp/modules/dashboard_module/controller/dashboard_controller.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/wellness_module/controllers/welness_controller.dart';
import 'package:watchapp/modules/health_module/controller/health_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.put(HealthController());
    Get.put(WellnessController());
  }
}
