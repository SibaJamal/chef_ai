import 'package:equatable/equatable.dart';

import '../../domain/entities/meal.dart';

sealed class RecipeEvent extends Equatable {
  const RecipeEvent();

  @override
  List<Object?> get props => [];
}

final class RecipesLoadRequested extends RecipeEvent {
  const RecipesLoadRequested();
}

final class RecipeAddRequested extends RecipeEvent {
  const RecipeAddRequested({required this.id, required this.meal});

  final String id;
  final Meal meal;

  @override
  List<Object?> get props => [id, meal];
}

final class RecipeDeleteRequested extends RecipeEvent {
  const RecipeDeleteRequested(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}

final class RecipeUpdateRequested extends RecipeEvent {
  const RecipeUpdateRequested({required this.id, required this.meal});

  final String id;
  final Meal meal;

  @override
  List<Object?> get props => [id, meal];
}
