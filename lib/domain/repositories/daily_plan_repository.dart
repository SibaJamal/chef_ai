import 'package:chef_ai/core/errors/failure.dart';
import 'package:fpdart/fpdart.dart';

import '../daily_plan/saved_daily_plan.dart';
import '../entities/meal_plan.dart';
import '../entities/meal_plan_input.dart';

abstract class DailyPlanRepository {
  Future<Either<Failure, MealPlan>> generateDailyPlan(MealPlanInput input);
  Future<SavedDailyPlan?> loadSavedPlan();
  Future<void> saveDailyPlan(MealPlan plan, MealPlanInput input);
  Future<void> clearSavedPlan();
}
