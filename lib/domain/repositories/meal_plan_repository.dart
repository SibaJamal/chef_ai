import 'package:chef_ai/core/errors/failure.dart';
import 'package:chef_ai/domain/entities/meal_plan.dart';
import 'package:chef_ai/domain/entities/meal_plan_input.dart';
import 'package:fpdart/fpdart.dart';

abstract class MealPlanRepository {
  Future<Either<Failure, MealPlan>> generateMealPlan(MealPlanInput input);
}
