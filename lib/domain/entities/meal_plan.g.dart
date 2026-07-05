// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_plan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MealPlan _$MealPlanFromJson(Map<String, dynamic> json) => MealPlan(
  breakfast: Meal.fromJson(json['breakfast'] as Map<String, dynamic>),
  lunch: Meal.fromJson(json['lunch'] as Map<String, dynamic>),
  dinner: Meal.fromJson(json['dinner'] as Map<String, dynamic>),
  snacks: (json['snacks'] as List<dynamic>)
      .map((e) => Meal.fromJson(e as Map<String, dynamic>))
      .toList(),
  totalCalories: (json['totalCalories'] as num).toInt(),
  protein: (json['protein'] as num).toDouble(),
  vegetarian: json['vegetarian'] as bool,
);

Map<String, dynamic> _$MealPlanToJson(MealPlan instance) => <String, dynamic>{
  'breakfast': instance.breakfast.toJson(),
  'lunch': instance.lunch.toJson(),
  'dinner': instance.dinner.toJson(),
  'snacks': instance.snacks.map((e) => e.toJson()).toList(),
  'totalCalories': instance.totalCalories,
  'protein': instance.protein,
  'vegetarian': instance.vegetarian,
};
