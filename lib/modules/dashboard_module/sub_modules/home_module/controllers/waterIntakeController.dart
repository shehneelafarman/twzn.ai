import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class WaterIntakeController extends GetxController {
  final int totalGlasses;
  RxInt currentGlasses = 0.obs;

  WaterIntakeController({this.totalGlasses = 8});

  void addGlass() {
    if (currentGlasses.value < totalGlasses) {
      currentGlasses.value++;
    }
  }

  bool get isFull => currentGlasses.value >= totalGlasses;
}
