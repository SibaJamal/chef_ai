import 'package:equatable/equatable.dart';

class MealPlanInput extends Equatable {
  const MealPlanInput({
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.mealsPerDay,
    required this.vegetarian,
  });

  factory MealPlanInput.fromJson(Map<String, dynamic> json) {
    return MealPlanInput(
      calories: (json['calories'] as num).toInt(),
      protein: (json['protein'] as num).toInt(),
      carbs: (json['carbs'] as num).toInt(),
      mealsPerDay: (json['mealsPerDay'] as num).toInt(),
      vegetarian: json['vegetarian'] as bool,
    );
  }

  final int calories;
  final int protein;
  final int carbs;
  final int mealsPerDay;
  final bool vegetarian;

  Map<String, dynamic> toJson() => {
        'calories': calories,
        'protein': protein,
        'carbs': carbs,
        'mealsPerDay': mealsPerDay,
        'vegetarian': vegetarian,
      };

  @override
  List<Object?> get props => [calories, protein, carbs, mealsPerDay, vegetarian];
}
