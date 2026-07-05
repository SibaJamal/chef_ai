import 'package:chef_ai/domain/entities/meal_plan.dart';
import 'package:chef_ai/domain/entities/meal_plan_input.dart';

import 'daily_plans_local_data_source.dart';
import 'user_settings_local_data_source.dart';

class StoredMealPlan {
  const StoredMealPlan({required this.mealPlan, required this.input});

  final MealPlan mealPlan;
  final MealPlanInput input;
}

abstract class MealPlanStorageService {
  Future<StoredMealPlan?> loadApprovedPlan();
  Future<void> saveApprovedPlan(MealPlan mealPlan, MealPlanInput input);
  Future<void> clearApprovedPlan();
}

class MealPlanStorageServiceImpl implements MealPlanStorageService {
  MealPlanStorageServiceImpl({
    required DailyPlansLocalDataSource dailyPlansLocalDataSource,
    required UserSettingsLocalDataSource userSettingsLocalDataSource,
  })  : _dailyPlansLocalDataSource = dailyPlansLocalDataSource,
        _userSettingsLocalDataSource = userSettingsLocalDataSource;

  final DailyPlansLocalDataSource _dailyPlansLocalDataSource;
  final UserSettingsLocalDataSource _userSettingsLocalDataSource;

  @override
  Future<StoredMealPlan?> loadApprovedPlan() async {
    final raw = _dailyPlansLocalDataSource.getApprovedPlan();
    if (raw == null) return null;

    final inputJson = Map<String, dynamic>.from(raw['input'] as Map);
    final planJson = Map<String, dynamic>.from(raw['mealPlan'] as Map);

    return StoredMealPlan(
      mealPlan: MealPlan.fromJson(planJson),
      input: MealPlanInput.fromJson(inputJson),
    );
  }

  @override
  Future<void> saveApprovedPlan(MealPlan mealPlan, MealPlanInput input) async {
    final payload = {
      'input': input.toJson(),
      'mealPlan': mealPlan.toJson(),
    };

    await _dailyPlansLocalDataSource.saveApprovedPlan(payload);
    await _userSettingsLocalDataSource.saveSettings(input.toJson());
  }

  @override
  Future<void> clearApprovedPlan() async {
    await _dailyPlansLocalDataSource.clearApprovedPlan();
  }
}
