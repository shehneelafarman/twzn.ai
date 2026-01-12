import 'meal_model.dart';

class NutritionModel {
  String id;
  String userId;
  List<MealModel> meals;
  int totalGlasses;
  int waterTaken;
  int totalProtein;
  int proteinConsumed;
  int totalCalories;
  int caloriesConsumed;

  NutritionModel({
    required this.id,
    required this.userId,
    required this.meals,
    this.totalGlasses = 8,
    this.waterTaken = 0,
    this.totalProtein = 80,
    this.proteinConsumed = 0,
    this.totalCalories = 2000,
    this.caloriesConsumed = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'meals': meals.map((e) => e.toMap()).toList(),
      'totalGlasses': totalGlasses,
      'waterTaken': waterTaken,
      'totalProtein': totalProtein,
      'proteinConsumed': proteinConsumed,
      'totalCalories': totalCalories,
      'caloriesConsumed': caloriesConsumed,
    };
  }

  factory NutritionModel.fromMap(String id, Map<String, dynamic> map) {
    return NutritionModel(
      id: id,
      userId: map['userId'] ?? '',
      meals: map['meals'] != null
          ? List<MealModel>.from(
              (map['meals'] as List).map((x) => MealModel.fromMap(x)))
          : [],
      totalGlasses: map['totalGlasses'] ?? 8,
      waterTaken: map['waterTaken'] ?? 0,
      totalProtein: map['totalProtein'] ?? 80,
      proteinConsumed: map['proteinConsumed'] ?? 0,
      totalCalories: map['totalCalories'] ?? 2000,
      caloriesConsumed: map['caloriesConsumed'] ?? 0,
    );
  }
}
