import 'package:equatable/equatable.dart';

import '../entities/meal_plan.dart';
import '../entities/meal_plan_input.dart';

class SavedDailyPlan extends Equatable {
  const SavedDailyPlan({required this.plan, required this.input});

  final MealPlan plan;
  final MealPlanInput input;

  @override
  List<Object?> get props => [plan, input];
}
