class MealEntry {
  final DateTime date;
  final String mealType;
  final String name;
  final double protein;

  MealEntry({
    required this.date,
    required this.mealType,
    required this.name,
    required this.protein,
  });

  Map<String, dynamic> toMap() => {
        'date': date.toIso8601String(),
        'mealType': mealType,
        'name': name,
        'protein': protein,
      };

  static MealEntry? fromMap(Map<dynamic, dynamic>? map) {
    if (map == null) return null;
    final dateStr = map['date'] as String?;
    final mealType = map['mealType'] as String?;
    final name = map['name'] as String?;
    final protein = map['protein'];
    if (dateStr == null || mealType == null || name == null || protein == null) {
      return null;
    }
    return MealEntry(
      date: DateTime.parse(dateStr),
      mealType: mealType,
      name: name,
      protein: (protein as num).toDouble(),
    );
  }
}
