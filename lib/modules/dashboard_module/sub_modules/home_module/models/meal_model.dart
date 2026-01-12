import 'package:cloud_firestore/cloud_firestore.dart';

class MealModel {
  String mealType; // add this
  String foodItem;
  int calories;
  int protein;
  Timestamp timestamp;

  MealModel({
    required this.mealType, // new
    required this.foodItem,
    required this.calories,
    required this.protein,
    Timestamp? timestamp,
  }) : this.timestamp = timestamp ?? Timestamp.now();

  Map<String, dynamic> toMap() {
    return {
      'mealType': mealType, // new
      'foodItem': foodItem,
      'calories': calories,
      'protein': protein,
      'timestamp': timestamp,
    };
  }

  factory MealModel.fromMap(Map<String, dynamic> map) {
    return MealModel(
      mealType: map['mealType'] ?? '',
      foodItem: map['foodItem'] ?? '',
      calories: map['calories'] ?? 0,
      protein: map['protein'] ?? 0,
      timestamp: map['timestamp'] ?? Timestamp.now(),
    );
  }
}
