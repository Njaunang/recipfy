import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipfy/features/recipes/data/models/recipe_model.dart';
import 'package:recipfy/features/recipes/providers/wishlist_provider.dart';

class RecipeDetailScreen extends ConsumerWidget {
  final Recipe recipe;

  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wishlist = ref.watch(wishlistProvider);
    final notifier = ref.read(wishlistProvider.notifier);
    final isFav = wishlist.contains(recipe.id);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: recipe.id,
                child: Image.network(recipe.image, fit: BoxFit.cover),
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: Colors.red,
                ),
                onPressed: () => notifier.toggle(recipe.id),
              ),
            ],
          ),

          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipe.name,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),

                  Wrap(
                    spacing: 16,
                    children: [
                      info(Icons.timer, '${recipe.prepTimeMinutes} min prep'),
                      info(
                        Icons.local_fire_department,
                        '${recipe.cookTimeMinutes} min cook',
                      ),
                      info(Icons.restaurant, '${recipe.servings} servings'),
                      info(Icons.speed, recipe.difficulty),
                      info(
                        Icons.monitor_heart,
                        '${recipe.caloriesPerServing} cal',
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    "Ingredients",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 12),

                  ...recipe.instructions.map(
                    (e) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Text('• $e'),
                    ),
                  ),
                  const SizedBox(height: 24),

                  const Text(
                    "Instructions",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 12),

                  ...recipe.instructions.map(
                    (e) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Text('• $e'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget info(IconData icon, String text) {
    return Chip(avatar: Icon(icon, size: 18), label: Text(text));
  }
}
