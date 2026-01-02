class MoodData {
  final DateTime date;
  final int moodValue;

  MoodData(this.date, this.moodValue);

  Map<String, dynamic> toMap() => {
        'date': date.toIso8601String(),
        'moodValue': moodValue,
      };

  static MoodData? fromMap(Map<dynamic, dynamic>? map) {
    if (map == null) return null;
    final dateString = map['date'] as String?;
    final value = map['moodValue'] as int?;
    if (dateString == null || value == null) return null;
    return MoodData(DateTime.parse(dateString), value);
  }
}
