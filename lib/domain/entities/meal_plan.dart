import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

import 'meal.dart';

part 'meal_plan.g.dart';

@JsonSerializable(explicitToJson: true)
class MealPlan extends Equatable {
  const MealPlan({
    required this.breakfast,
    required this.lunch,
    required this.dinner,
    required this.snacks,
    required this.totalCalories,
    required this.protein,
    required this.vegetarian,
  });

  factory MealPlan.fromJson(Map<String, dynamic> json) => _$MealPlanFromJson(json);

  final Meal breakfast;
  final Meal lunch;
  final Meal dinner;
  final List<Meal> snacks;
  final int totalCalories;
  final double protein;
  final bool vegetarian;

  Map<String, dynamic> toJson() => _$MealPlanToJson(this);

  @override
  List<Object?> get props => [
        breakfast,
        lunch,
        dinner,
        snacks,
        totalCalories,
        protein,
        vegetarian,
      ];
}
