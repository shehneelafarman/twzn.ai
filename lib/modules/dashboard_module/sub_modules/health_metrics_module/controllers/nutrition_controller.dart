import 'package:get/get.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/health_metrics_module/models/meal_entry.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/health_metrics_module/services/nutrition_storage_service.dart';

class NutritionController extends GetxController {
  final RxList<MealEntry> todayMeals = <MealEntry>[].obs;
  final RxDouble proteinToday = 0.0.obs;
  final double proteinGoal = 85;

  @override
  void onInit() {
    super.onInit();
    _loadToday();
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  Future<void> _loadToday() async {
    final now = DateTime.now();
    final meals = await NutritionStorageService.instance.loadMealsFor(now);
    todayMeals.assignAll(meals);
    _recalculate();
  }

  void _recalculate() {
    proteinToday.value =
        todayMeals.fold<double>(0, (sum, meal) => sum + meal.protein);
  }

  Future<void> addMeal({
    required String mealType,
    required String name,
    required double protein,
  }) async {
    final now = DateTime.now();
    // ensure list is for today; if not, reset
    if (todayMeals.isNotEmpty && !_isSameDay(todayMeals.last.date, now)) {
      todayMeals.clear();
    }
    todayMeals.add(MealEntry(date: now, mealType: mealType, name: name, protein: protein));
    _recalculate();
    await NutritionStorageService.instance.saveMealsFor(now, todayMeals);
  }
}
