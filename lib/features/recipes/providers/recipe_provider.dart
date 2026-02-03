import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipfy/features/recipes/data/models/recipe_model.dart';
import 'package:recipfy/features/recipes/data/services/recipe_service.dart';

/// Service provider (dependency injection)
final recipeServiceProvider = Provider<RecipeService>((ref) {
  return RecipeService();
});

/// Recipes fetch provider
final recipesProvider = FutureProvider<List<Recipe>>((ref) async {
  final service = ref.read(recipeServiceProvider);
  return service.fetchRecipes();
});
