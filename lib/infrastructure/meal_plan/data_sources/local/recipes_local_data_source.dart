import 'package:hive_flutter/hive_flutter.dart';

import 'hive/hive_boxes.dart';

abstract class RecipesLocalDataSource {
  List<Map<String, dynamic>> getAllRecipes();
  Future<void> saveRecipe(String id, Map<String, dynamic> recipe);
  Future<void> deleteRecipe(String id);
}

class RecipesLocalDataSourceImpl implements RecipesLocalDataSource {
  Box<dynamic> get _box => Hive.box(HiveBoxes.recipesBox);

  @override
  List<Map<String, dynamic>> getAllRecipes() {
    return _box.values
        .whereType<Map>()
        .map((value) => Map<String, dynamic>.from(value))
        .toList();
  }

  @override
  Future<void> saveRecipe(String id, Map<String, dynamic> recipe) async {
    await _box.put(id, recipe);
  }

  @override
  Future<void> deleteRecipe(String id) async {
    await _box.delete(id);
  }
}
