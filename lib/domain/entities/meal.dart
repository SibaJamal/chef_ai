import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'meal.g.dart';

@JsonSerializable()
class Meal extends Equatable {
  const Meal({
    required this.name,
    required this.ingredients,
    required this.preparationSteps,
    required this.protein,
    required this.carbs,
    required this.calories,
    required this.proteinPercentage,
    required this.carbsPercentage,
    required this.caloriesPercentage,
  });

  factory Meal.fromJson(Map<String, dynamic> json) => _$MealFromJson(json);

  final String name;
  final List<String> ingredients;
  final List<String> preparationSteps;
  final double protein;
  final double carbs;
  final int calories;
  final double proteinPercentage;
  final double carbsPercentage;
  final double caloriesPercentage;

  Map<String, dynamic> toJson() => _$MealToJson(this);

  @override
  List<Object?> get props => [
        name,
        ingredients,
        preparationSteps,
        protein,
        carbs,
        calories,
        proteinPercentage,
        carbsPercentage,
        caloriesPercentage,
      ];
}
