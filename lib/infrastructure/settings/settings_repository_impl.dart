import 'package:chef_ai/domain/entities/meal_plan_input.dart';
import 'package:chef_ai/domain/repositories/settings_repository.dart';
import 'package:chef_ai/infrastructure/meal_plan/data_sources/local/user_settings_local_data_source.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl({required UserSettingsLocalDataSource localDataSource})
      : _localDataSource = localDataSource;

  final UserSettingsLocalDataSource _localDataSource;

  @override
  Future<MealPlanInput?> loadSettings() async {
    final raw = _localDataSource.getSettings();
    if (raw == null) return null;
    return MealPlanInput.fromJson(raw);
  }

  @override
  Future<void> saveSettings(MealPlanInput settings) {
    return _localDataSource.saveSettings(settings.toJson());
  }

  @override
  Future<void> clearSettings() {
    return _localDataSource.clearSettings();
  }
}
