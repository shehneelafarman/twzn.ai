import 'package:get/get.dart';

class DashboardController extends GetxController {
   var currentIndex = 2.obs;

  void changeTab(int index) {
    currentIndex.value = index;
  }
}