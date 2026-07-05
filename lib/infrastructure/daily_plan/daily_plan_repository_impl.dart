import 'package:chef_ai/core/errors/failure.dart';
import 'package:fpdart/fpdart.dart';

import 'package:chef_ai/domain/daily_plan/saved_daily_plan.dart';
import 'package:chef_ai/domain/entities/meal_plan.dart';
import 'package:chef_ai/domain/entities/meal_plan_input.dart';
import 'package:chef_ai/domain/repositories/daily_plan_repository.dart';
import 'package:chef_ai/domain/repositories/meal_plan_repository.dart';
import 'package:chef_ai/infrastructure/meal_plan/data_sources/local/meal_plan_storage_service.dart';

class DailyPlanRepositoryImpl implements DailyPlanRepository {
  DailyPlanRepositoryImpl({
    required MealPlanRepository mealPlanRepository,
    required MealPlanStorageService mealPlanStorageService,
  })  : _mealPlanRepository = mealPlanRepository,
        _mealPlanStorageService = mealPlanStorageService;

  final MealPlanRepository _mealPlanRepository;
  final MealPlanStorageService _mealPlanStorageService;

  @override
  Future<Either<Failure, MealPlan>> generateDailyPlan(MealPlanInput input) {
    return _mealPlanRepository.generateMealPlan(input);
  }

  @override
  Future<SavedDailyPlan?> loadSavedPlan() async {
    final stored = await _mealPlanStorageService.loadApprovedPlan();
    if (stored == null) return null;

    return SavedDailyPlan(plan: stored.mealPlan, input: stored.input);
  }

  @override
  Future<void> saveDailyPlan(MealPlan plan, MealPlanInput input) {
    return _mealPlanStorageService.saveApprovedPlan(plan, input);
  }

  @override
  Future<void> clearSavedPlan() {
    return _mealPlanStorageService.clearApprovedPlan();
  }
}
