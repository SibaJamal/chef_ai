import 'package:chef_ai/domain/entities/meal.dart';
import 'package:chef_ai/domain/recipes/saved_recipe.dart';
import 'package:chef_ai/domain/repositories/recipe_repository.dart';
import 'package:chef_ai/infrastructure/meal_plan/data_sources/local/recipes_local_data_source.dart';

class RecipeRepositoryImpl implements RecipeRepository {
  RecipeRepositoryImpl({required RecipesLocalDataSource localDataSource})
      : _localDataSource = localDataSource;

  final RecipesLocalDataSource _localDataSource;

  @override
  Future<List<SavedRecipe>> getRecipes() async {
    return _localDataSource.getAllRecipes().map(_mapToSavedRecipe).toList();
  }

  @override
  Future<void> addRecipe(String id, Meal meal) async {
    await _localDataSource.saveRecipe(id, _mealToStorageMap(id, meal));
  }

  @override
  Future<void> deleteRecipe(String id) async {
    await _localDataSource.deleteRecipe(id);
  }

  @override
  Future<void> updateRecipe(String id, Meal meal) async {
    await _localDataSource.saveRecipe(id, _mealToStorageMap(id, meal));
  }

  SavedRecipe _mapToSavedRecipe(Map<String, dynamic> map) {
    final id = map['id'] as String? ?? map['name'] as String;
    final mealJson = Map<String, dynamic>.from(map)..remove('id');
    return SavedRecipe(id: id, meal: Meal.fromJson(mealJson));
  }

  Map<String, dynamic> _mealToStorageMap(String id, Meal meal) {
    return {
      'id': id,
      ...meal.toJson(),
    };
  }
}
