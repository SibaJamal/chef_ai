// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Meal _$MealFromJson(Map<String, dynamic> json) => Meal(
  name: json['name'] as String,
  ingredients: (json['ingredients'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  preparationSteps: (json['preparationSteps'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  protein: (json['protein'] as num).toDouble(),
  carbs: (json['carbs'] as num).toDouble(),
  calories: (json['calories'] as num).toInt(),
  proteinPercentage: (json['proteinPercentage'] as num).toDouble(),
  carbsPercentage: (json['carbsPercentage'] as num).toDouble(),
  caloriesPercentage: (json['caloriesPercentage'] as num).toDouble(),
);

Map<String, dynamic> _$MealToJson(Meal instance) => <String, dynamic>{
  'name': instance.name,
  'ingredients': instance.ingredients,
  'preparationSteps': instance.preparationSteps,
  'protein': instance.protein,
  'carbs': instance.carbs,
  'calories': instance.calories,
  'proteinPercentage': instance.proteinPercentage,
  'carbsPercentage': instance.carbsPercentage,
  'caloriesPercentage': instance.caloriesPercentage,
};
