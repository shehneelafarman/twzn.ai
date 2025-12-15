# Nutrition Hive Storage Guide

## What was added
- Persistent nutrition storage with Hive (`nutrition_meals` box).
- Model: `MealEntry` (date, mealType, name, protein).
- Service: `NutritionStorageService` to load/save meals per day (keyed by `yyyy-MM-dd`).
- Controller: `NutritionController` to manage today’s meals and protein total.
- UI wiring: `NutritionScreen` renders today’s meals and updates protein progress; `AddFoodDialog` saves to Hive.

## Steps (how to run)
1. Install deps: `flutter pub get`.
2. Nothing else to init; Hive is set up in `NutritionStorageService` with `Hive.initFlutter()` on first use.

## How it works (why)
- Each day is stored separately so daily totals don’t mix.
- When you add a meal, it appends to today’s list, recalculates protein, and persists.
- On new day, the controller clears stale meals before adding the first meal of the day.

## API surface
- `NutritionController.addMeal({mealType, name, protein})`
- `NutritionController.todayMeals` (RxList<MealEntry>)
- `NutritionController.proteinToday` (RxDouble)
- `NutritionController.proteinGoal` (double constant)

## Storage shape
- Box: `nutrition_meals`
- Key: ISO date string `yyyy-MM-dd`
- Value: `List<Map>` where each map: `{date, mealType, name, protein}`

## Updating data
- Call `addMeal` (UI does this via `AddFoodDialog`).
- Protein bar reacts via `Obx` to `proteinToday`.
- Meals list renders from `todayMeals`.

## Deleting / clearing
- To clear a day: load from service, set empty list, call `saveMealsFor(date, [])`.
- To remove a single meal: modify `todayMeals`, call `_recalculate()`, then `saveMealsFor`.

## Usage in UI
- `AddFoodDialog` collects name/meal type/protein and calls `NutritionController.addMeal`.
- `NutritionScreen` displays:
  - Protein progress (`proteinToday` / `proteinGoal`)
  - “Today’s Meals” list from `todayMeals`

## Notes
- Hive boxes open lazily; no manual init needed elsewhere.
- Protein values default to 0 if parse fails to avoid crashes.
