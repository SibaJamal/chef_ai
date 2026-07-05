import 'package:hive_flutter/hive_flutter.dart';

import 'hive/hive_boxes.dart';

abstract class DailyPlansLocalDataSource {
  Map<String, dynamic>? getApprovedPlan();
  Future<void> saveApprovedPlan(Map<String, dynamic> payload);
  Future<void> clearApprovedPlan();
}

class DailyPlansLocalDataSourceImpl implements DailyPlansLocalDataSource {
  Box<dynamic> get _box => Hive.box(HiveBoxes.dailyPlansBox);

  @override
  Map<String, dynamic>? getApprovedPlan() {
    final raw = _box.get(HiveKeys.approvedPlan);
    if (raw is! Map) return null;
    return Map<String, dynamic>.from(raw);
  }

  @override
  Future<void> saveApprovedPlan(Map<String, dynamic> payload) async {
    await _box.put(HiveKeys.approvedPlan, payload);
  }

  @override
  Future<void> clearApprovedPlan() async {
    await _box.delete(HiveKeys.approvedPlan);
  }
}
