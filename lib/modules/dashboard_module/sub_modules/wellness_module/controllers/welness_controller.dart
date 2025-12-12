import 'package:get/get.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/wellness_module/models/mood_data.dart';

class WellnessController extends GetxController {
  ///////////////////////////////////////////////////////////
  ///////////////////////////////////////////////////////////
  /////////////////Dummy data to show in chart///////////////
  List<MoodData> last30DaysMood = [
  MoodData(DateTime.now().subtract(Duration(days: 29)), 3),
  MoodData(DateTime.now().subtract(Duration(days: 28)), 4),
  MoodData(DateTime.now().subtract(Duration(days: 27)), 2),
  MoodData(DateTime.now().subtract(Duration(days: 26)), 5),
  MoodData(DateTime.now().subtract(Duration(days: 25)), 3),
  MoodData(DateTime.now().subtract(Duration(days: 24)), 1),
  MoodData(DateTime.now().subtract(Duration(days: 23)), 2),
  MoodData(DateTime.now().subtract(Duration(days: 22)), 4),
  MoodData(DateTime.now().subtract(Duration(days: 21)), 3),
  MoodData(DateTime.now().subtract(Duration(days: 20)), 5),
  MoodData(DateTime.now().subtract(Duration(days: 19)), 2),
  MoodData(DateTime.now().subtract(Duration(days: 18)), 4),
  MoodData(DateTime.now().subtract(Duration(days: 17)), 3),
  MoodData(DateTime.now().subtract(Duration(days: 16)), 1),
  MoodData(DateTime.now().subtract(Duration(days: 15)), 2),
  MoodData(DateTime.now().subtract(Duration(days: 14)), 3),
  MoodData(DateTime.now().subtract(Duration(days: 13)), 5),
  MoodData(DateTime.now().subtract(Duration(days: 12)), 4),
  MoodData(DateTime.now().subtract(Duration(days: 11)), 3),
  MoodData(DateTime.now().subtract(Duration(days: 10)), 2),
  MoodData(DateTime.now().subtract(Duration(days: 9)), 1),
  MoodData(DateTime.now().subtract(Duration(days: 8)), 4),
  MoodData(DateTime.now().subtract(Duration(days: 7)), 3),
  MoodData(DateTime.now().subtract(Duration(days: 6)), 5),
  MoodData(DateTime.now().subtract(Duration(days: 5)), 2),
  MoodData(DateTime.now().subtract(Duration(days: 4)), 3),
  MoodData(DateTime.now().subtract(Duration(days: 3)), 4),
  MoodData(DateTime.now().subtract(Duration(days: 2)), 2),
  MoodData(DateTime.now().subtract(Duration(days: 1)), 5),
  MoodData(DateTime.now(), 3),
];

  ///////////////////////////////////////////////////////////
  ///////////////////////////////////////////////////////////
}
