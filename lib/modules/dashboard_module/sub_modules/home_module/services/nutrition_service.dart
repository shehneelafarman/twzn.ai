import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/models/meal_model.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/home_module/models/nutrition_model.dart';

class NutritionService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String collectionName = 'nutrition';

  /// Save or update daily nutrition
  Future<void> saveMeal(String userId, MealModel meal) async {
    String date = DateTime.now().toIso8601String().split('T')[0]; // YYYY-MM-DD
    DocumentReference docRef = _firestore
        .collection('users')
        .doc(userId)
        .collection(collectionName)
        .doc(date);

    DocumentSnapshot snapshot = await docRef.get();

    if (snapshot.exists) {
      // Update existing doc
      Map<String, dynamic> data = snapshot.data() as Map<String, dynamic>;
      List meals = data['meals'] ?? [];
      meals.add(meal.toMap());

      int currentProtein = data['proteinConsumed'] ?? 0;
      int currentCalories = data['caloriesConsumed'] ?? 0;

      await docRef.update({
        'meals': meals,
        'proteinConsumed': currentProtein + meal.protein,
        'caloriesConsumed': currentCalories + meal.calories,
      });
    } else {
      // Create new doc
      final nutrition = NutritionModel(
        id: date,
        userId: userId,
        // date: date,
        meals: [meal],
        proteinConsumed: meal.protein,
        caloriesConsumed: meal.calories,
        waterTaken: 0,
        totalGlasses: 8,
        totalProtein: 80,
        totalCalories: 2000,
      );

      await docRef.set(nutrition.toMap());
    }
  }

  /// Fetch today's nutrition
  Future<NutritionModel?> fetchTodayNutrition(String userId) async {
    String date = DateTime.now().toIso8601String().split('T')[0];
    DocumentReference docRef = _firestore
        .collection('users')
        .doc(userId)
        .collection(collectionName)
        .doc(date);

    DocumentSnapshot snapshot = await docRef.get();

    if (snapshot.exists) {
      return NutritionModel.fromMap(snapshot.id, snapshot.data()! as Map<String, dynamic>);
    } else {
      return null;
    }
  }

  /// Update water intake
  Future<void> addWater(String userId) async {
    String date = DateTime.now().toIso8601String().split('T')[0];
    DocumentReference docRef = _firestore
        .collection('users')
        .doc(userId)
        .collection(collectionName)
        .doc(date);

    DocumentSnapshot snapshot = await docRef.get();

    if (snapshot.exists) {
      int waterTaken = (snapshot.get('waterTaken') ?? 0) + 1;
      int totalGlasses = snapshot.get('totalGlasses') ?? 8;

      if (waterTaken > totalGlasses) waterTaken = totalGlasses;

      await docRef.update({'waterTaken': waterTaken});
    } else {
      // Create new doc with 1 glass of water
      final nutrition = NutritionModel(
        id: date,
        userId: userId,
        // date: date,
        meals: [],
        proteinConsumed: 0,
        caloriesConsumed: 0,
        waterTaken: 1,
        totalGlasses: 8,
        totalProtein: 80,
        totalCalories: 2000,
      );

      await docRef.set(nutrition.toMap());
    }
  }
}
