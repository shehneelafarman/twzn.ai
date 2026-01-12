import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/nutrition_model.dart';
import '../models/meal_model.dart';

class HomeNutritionController extends GetxController {
  Rx<NutritionModel?> nutrition = Rx<NutritionModel?>(null);

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get todayDocId {
    final now = DateTime.now();
    return "${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')}";
  }

  @override
  void onInit() {
    super.onInit();
    fetchNutrition();
  }

  Future<void> fetchNutrition() async {
    final user = _auth.currentUser;
    if (user == null) return;

    final doc = _firestore
        .collection('users')
        .doc(user.uid)
        .collection('nutrition')
        .doc(todayDocId);

    try {
      final snapshot = await doc.get();

      if (snapshot.exists) {
        final data = snapshot.data();
        if (data != null) {
          nutrition.value = NutritionModel.fromMap(snapshot.id, data);
        }
      } else {
        final newNutrition = NutritionModel(
          id: todayDocId,
          userId: user.uid,
          meals: [],
          totalGlasses: 8,
          waterTaken: 0,
          totalProtein: 80,
          proteinConsumed: 0,
          totalCalories: 2000,
          caloriesConsumed: 0,
        );

        await doc.set(newNutrition.toMap());
        nutrition.value = newNutrition;
      }
    } catch (e) {
      print("Error fetching nutrition: $e");
    }
  }

  Future<void> addMeal(MealModel meal) async {
    if (nutrition.value == null) return;
    final user = _auth.currentUser;
    if (user == null) return;

    try {
      nutrition.value!.meals.add(meal);
      nutrition.value!.proteinConsumed += meal.protein;
      nutrition.value!.caloriesConsumed += meal.calories;

      final doc = _firestore
          .collection('users')
          .doc(user.uid)
          .collection('nutrition')
          .doc(todayDocId);

      await doc.update(nutrition.value!.toMap());
      nutrition.refresh();
    } catch (e) {
      print("Error adding meal: $e");
    }
  }

  Future<void> addWater() async {
    if (nutrition.value == null) return;
    final user = _auth.currentUser;
    if (user == null) return;

    if (nutrition.value!.waterTaken >= nutrition.value!.totalGlasses) return;

    try {
      nutrition.value!.waterTaken += 1;

      final doc = _firestore
          .collection('users')
          .doc(user.uid)
          .collection('nutrition')
          .doc(todayDocId);

      await doc.update({'waterTaken': nutrition.value!.waterTaken});
      nutrition.refresh();
    } catch (e) {
      print("Error adding water: $e");
    }
  }
}
