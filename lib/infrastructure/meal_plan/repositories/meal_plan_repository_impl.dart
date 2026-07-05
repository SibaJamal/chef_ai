import 'dart:convert';

import 'package:chef_ai/core/errors/failure.dart';
import 'package:chef_ai/domain/entities/meal_plan.dart';
import 'package:chef_ai/domain/entities/meal_plan_input.dart';
import 'package:chef_ai/domain/repositories/meal_plan_repository.dart';
import 'package:chef_ai/infrastructure/meal_plan/data_sources/remote/gemini_api_service.dart';
import 'package:fpdart/fpdart.dart';


class MealPlanRepositoryImpl implements MealPlanRepository {
  MealPlanRepositoryImpl({required GeminiApiService geminiApiService})
      : _geminiApiService = geminiApiService;

  final GeminiApiService _geminiApiService;

  @override
  Future<Either<Failure, MealPlan>> generateMealPlan(
      MealPlanInput input,
      ) async {
    try {
      final prompt = _buildPrompt(input);

      final rawJson =
      await _retryGenerate(() => _geminiApiService.generateJson(prompt: prompt));

      final mealPlan = _parseMealPlan(rawJson);

      return Right(mealPlan);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (error) {
      return Left(ParseFailure(error.toString()));
    }
  }

  // RETRY (fixes random 429 / failures)
  Future<String> _retryGenerate(Future<String> Function() call) async {
    int attempts = 0;

    while (true) {
      try {
        return await call();
      } catch (e) {
        attempts++;

        if (attempts >= 3) rethrow;

        await Future.delayed(
          Duration(seconds: attempts * 2),
        );
      }
    }
  }

  // PROMPT (cleaner + stricter rules)
  String _buildPrompt(MealPlanInput input) {
    final snackCount = (input.mealsPerDay - 3).clamp(0, 3);

    return '''
You are a professional nutritionist and meal planner.

Create a SINGLE-DAY meal plan.

User targets:
- Calories: ${input.calories}
- Protein: ${input.protein}g
- Carbs: ${input.carbs}g
- Meals per day: ${input.mealsPerDay}
- Vegetarian: ${input.vegetarian}

STRICT RULES:
- Return ONLY valid JSON (no text, no markdown, no code blocks)
- Must strictly follow this structure
- All meals must be realistic food items
- Calories/macros must be as accurate as possible
- The plan ALWAYS has 3 main meals: breakfast, lunch, dinner
- The "snacks" array MUST contain EXACTLY $snackCount snack(s)
- Total meals (3 main meals + snacks) MUST equal ${input.mealsPerDay}
- If $snackCount is 0 → snacks MUST be an empty array []

PERCENTAGE RULES:
- All meal caloriePercentage values MUST sum to 100
- Protein and carbs percentages must also be consistent across meals

JSON SCHEMA:
{
  "breakfast": {
    "name": "",
    "ingredients": [],
    "preparationSteps": [],
    "protein": 0,
    "carbs": 0,
    "calories": 0,
    "proteinPercentage": 0,
    "carbsPercentage": 0,
    "caloriesPercentage": 0
  },
  "lunch": { ...same structure... },
  "dinner": { ...same structure... },
  "snacks": [ ...$snackCount snack object(s), each with the same structure as a meal... ],
  "totalCalories": 0,
  "protein": 0,
  "vegetarian": ${input.vegetarian}
}
''';
  }

  // -------------------------
  // SAFE JSON PARSING (FIXED)
  // -------------------------
  MealPlan _parseMealPlan(String rawJson) {
    String cleaned = rawJson.trim();

    // remove code fences if any
    if (cleaned.startsWith('```')) {
      cleaned = cleaned.replaceAll(RegExp(r'```(json)?'), '');
    }

    // extract ONLY JSON block (important fix)
    final start = cleaned.indexOf('{');
    final end = cleaned.lastIndexOf('}');

    if (start == -1 || end == -1) {
      throw const ParseFailure('Invalid JSON response from AI');
    }

    cleaned = cleaned.substring(start, end + 1);

    final decoded = jsonDecode(cleaned);

    if (decoded is! Map<String, dynamic>) {
      throw const ParseFailure('AI response is not a valid JSON object');
    }

    return MealPlan.fromJson(decoded);
  }
}