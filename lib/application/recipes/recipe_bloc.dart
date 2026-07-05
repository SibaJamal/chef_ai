import 'package:chef_ai/domain/repositories/recipe_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'recipe_event.dart';
import 'recipe_state.dart';

class RecipeBloc extends Bloc<RecipeEvent, RecipeState> {
  RecipeBloc({required RecipeRepository recipeRepository})
      : _recipeRepository = recipeRepository,
        super(const RecipeInitial()) {
    on<RecipesLoadRequested>(_onLoadRequested);
    on<RecipeAddRequested>(_onAddRequested);
    on<RecipeDeleteRequested>(_onDeleteRequested);
    on<RecipeUpdateRequested>(_onUpdateRequested);
  }

  final RecipeRepository _recipeRepository;

  Future<void> _onLoadRequested(
    RecipesLoadRequested event,
    Emitter<RecipeState> emit,
  ) async {
    emit(const RecipeLoading());
    try {
      final recipes = await _recipeRepository.getRecipes();
      emit(RecipeLoaded(recipes));
    } catch (error) {
      emit(RecipeLoaded(const [], errorMessage: error.toString()));
    }
  }

  Future<void> _onAddRequested(
    RecipeAddRequested event,
    Emitter<RecipeState> emit,
  ) async {
    try {
      await _recipeRepository.addRecipe(event.id, event.meal);
      final recipes = await _recipeRepository.getRecipes();
      emit(RecipeLoaded(recipes));
    } catch (error) {
      final current = state;
      if (current is RecipeLoaded) {
        emit(current.copyWith(errorMessage: error.toString()));
      }
    }
  }

  Future<void> _onDeleteRequested(
    RecipeDeleteRequested event,
    Emitter<RecipeState> emit,
  ) async {
    try {
      await _recipeRepository.deleteRecipe(event.id);
      final recipes = await _recipeRepository.getRecipes();
      emit(RecipeLoaded(recipes));
    } catch (error) {
      final current = state;
      if (current is RecipeLoaded) {
        emit(current.copyWith(errorMessage: error.toString()));
      }
    }
  }

  Future<void> _onUpdateRequested(
    RecipeUpdateRequested event,
    Emitter<RecipeState> emit,
  ) async {
    try {
      await _recipeRepository.updateRecipe(event.id, event.meal);
      final recipes = await _recipeRepository.getRecipes();
      emit(RecipeLoaded(recipes));
    } catch (error) {
      final current = state;
      if (current is RecipeLoaded) {
        emit(current.copyWith(errorMessage: error.toString()));
      }
    }
  }
}
