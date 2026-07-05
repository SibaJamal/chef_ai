import '../entities/meal_plan_input.dart';

abstract class SettingsRepository {
  Future<MealPlanInput?> loadSettings();
  Future<void> saveSettings(MealPlanInput settings);
  Future<void> clearSettings();
}
