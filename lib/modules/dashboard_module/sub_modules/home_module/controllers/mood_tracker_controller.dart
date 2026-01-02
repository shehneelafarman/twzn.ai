import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class MoodTrackerController extends GetxController {
  // Selected mood number (1,3,5,7,10)
  var selectedMood = 0.obs;

  void recordMood(int mood) {
    selectedMood.value = mood;
    // You can also save mood immediately if needed
  }
}
