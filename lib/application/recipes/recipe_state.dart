import 'package:equatable/equatable.dart';

import '../../domain/recipes/saved_recipe.dart';

sealed class RecipeState extends Equatable {
  const RecipeState();

  @override
  List<Object?> get props => [];
}

final class RecipeInitial extends RecipeState {
  const RecipeInitial();
}

final class RecipeLoading extends RecipeState {
  const RecipeLoading();
}

final class RecipeLoaded extends RecipeState {
  const RecipeLoaded(this.recipes, {this.errorMessage});

  final List<SavedRecipe> recipes;
  final String? errorMessage;

  RecipeLoaded copyWith({
    List<SavedRecipe>? recipes,
    String? errorMessage,
    bool clearError = false,
  }) {
    return RecipeLoaded(
      recipes ?? this.recipes,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [recipes, errorMessage];
}
