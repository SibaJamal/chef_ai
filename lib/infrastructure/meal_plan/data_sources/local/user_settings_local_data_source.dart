import 'package:hive_flutter/hive_flutter.dart';

import 'hive/hive_boxes.dart';

abstract class UserSettingsLocalDataSource {
  Map<String, dynamic>? getSettings();
  Future<void> saveSettings(Map<String, dynamic> settings);
  Future<void> clearSettings();
}

class UserSettingsLocalDataSourceImpl implements UserSettingsLocalDataSource {
  Box<dynamic> get _box => Hive.box(HiveBoxes.userSettingsBox);

  @override
  Map<String, dynamic>? getSettings() {
    final raw = _box.get(HiveKeys.lastUserInput);
    if (raw is! Map) return null;
    return Map<String, dynamic>.from(raw);
  }

  @override
  Future<void> saveSettings(Map<String, dynamic> settings) async {
    await _box.put(HiveKeys.lastUserInput, settings);
  }

  @override
  Future<void> clearSettings() async {
    await _box.delete(HiveKeys.lastUserInput);
  }
}
