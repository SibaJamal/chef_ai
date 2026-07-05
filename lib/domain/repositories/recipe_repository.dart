import '../entities/meal.dart';
import '../recipes/saved_recipe.dart';

abstract class RecipeRepository {
  Future<List<SavedRecipe>> getRecipes();
  Future<void> addRecipe(String id, Meal meal);
  Future<void> deleteRecipe(String id);
  Future<void> updateRecipe(String id, Meal meal);
}
