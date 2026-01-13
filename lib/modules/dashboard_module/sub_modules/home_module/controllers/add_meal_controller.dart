import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddMealController extends GetxController {
  final TextEditingController foodItemController = TextEditingController();
  final TextEditingController caloriesController = TextEditingController();
  final TextEditingController proteinController = TextEditingController();

  final RxString selectedMealType = "".obs;

  final List<String> mealTypes = [
    "Breakfast",
    "Lunch",
    "Snack",
    "Dinner",
  ];

  void setMealType(String value) {
    selectedMealType.value = value;
  }

  bool validate() {
    if (selectedMealType.value.isEmpty) {
      Get.snackbar("Error", "Please select meal type");
      return false;
    }
    if (foodItemController.text.isEmpty) {
      Get.snackbar("Error", "Please enter food item");
      return false;
    }
    if (caloriesController.text.isEmpty) {
      Get.snackbar("Error", "Please enter calories");
      return false;
    }
    if (proteinController.text.isEmpty) {
      Get.snackbar("Error", "Please enter protein");
      return false;
    }
    return true;
  }

  /// ✅ Clear all fields (used on Cancel)
  void clearFields() {
    foodItemController.clear();
    caloriesController.clear();
    proteinController.clear();
    selectedMealType.value = "";
  }

  void submitMeal() {
    if (!validate()) return;

    /// 👉 Ready to save in Firebase / API
    print("Meal Type: ${selectedMealType.value}");
    print("Food Item: ${foodItemController.text}");
    print("Calories: ${caloriesController.text}");
    print("Protein: ${proteinController.text}");

    clearFields(); // ✅ clear after submit
    Get.back();
  }

  /// ✅ Proper cleanup
  @override
  void onClose() {
    foodItemController.dispose();
    caloriesController.dispose();
    proteinController.dispose();
    super.onClose();
  }
}
