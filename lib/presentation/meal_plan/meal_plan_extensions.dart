import 'package:chef_ai/domain/entities/meal.dart';
import 'package:chef_ai/domain/entities/meal_plan.dart';

typedef MealEntry = ({String type, Meal meal, String emoji, String? recipeId});

extension MealEntryX on MealEntry {
  bool get isSavedRecipe => type == 'Recipe';
  bool get showMacroTracker => !isSavedRecipe;
}

extension MealMacroDisplay on Meal {
  String get proteinValueLabel => _macroRatioLabel(protein, proteinPercentage, 'g');
  String get carbsValueLabel => _macroRatioLabel(carbs, carbsPercentage, 'g');
  String get caloriesValueLabel => _macroRatioLabel(calories.toDouble(), caloriesPercentage, 'kcal');

  String _macroRatioLabel(double amount, double percentage, String unit) {
    final total = _dailyTotal(amount, percentage);
    if (total == null) {
      return unit == 'kcal'
          ? '${amount.round()} $unit'
          : '${amount.round()}$unit';
    }
    if (unit == 'kcal') {
      return '${amount.round()}/${total.round()} $unit';
    }
    return '${amount.round()}$unit/${total.round()}$unit';
  }

  double? _dailyTotal(double amount, double percentage) {
    if (percentage <= 0) return null;
    return amount * 100 / percentage;
  }
}

const _snackEmojis = ['🥜', '🍎', '🥕', '🧀'];

extension MealPlanPresentation on MealPlan {
  double get totalCarbs =>
      breakfast.carbs +
      lunch.carbs +
      dinner.carbs +
      snacks.fold(0, (sum, meal) => sum + meal.carbs);

  double get totalProtein =>
      breakfast.protein +
      lunch.protein +
      dinner.protein +
      snacks.fold(0, (sum, meal) => sum + meal.protein);

  /// Total number of meals in the plan: 3 main meals plus any snacks.
  /// The user can request from 3 (main meals only) up to 6 (with snacks).
  int get mealCount => 3 + snacks.length;

  List<MealEntry> get mealEntries {
    final entries = <MealEntry>[
      (type: 'Breakfast', meal: breakfast, emoji: '🍳', recipeId: null),
      (type: 'Lunch', meal: lunch, emoji: '🥗', recipeId: null),
      (type: 'Dinner', meal: dinner, emoji: '🍣', recipeId: null),
    ];

    for (var i = 0; i < snacks.length; i++) {
      final label = snacks.length > 1 ? 'Snack ${i + 1}' : 'Snack';
      entries.add((
        type: label,
        meal: snacks[i],
        emoji: _snackEmojis[i % _snackEmojis.length],
        recipeId: null,
      ));
    }

    return entries;
  }
}
