import 'package:equatable/equatable.dart';

import '../entities/meal.dart';

class SavedRecipe extends Equatable {
  const SavedRecipe({required this.id, required this.meal});

  final String id;
  final Meal meal;

  @override
  List<Object?> get props => [id, meal];
}
