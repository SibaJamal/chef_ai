import 'package:hive_flutter/hive_flutter.dart';

import 'hive_boxes.dart';

abstract final class HiveInitializer {
  static Future<void> init() async {
    await Hive.initFlutter();
    await Future.wait([
      Hive.openBox(HiveBoxes.recipesBox),
      Hive.openBox(HiveBoxes.dailyPlansBox),
      Hive.openBox(HiveBoxes.userSettingsBox),
    ]);
  }
}
