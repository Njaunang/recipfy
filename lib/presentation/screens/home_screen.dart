import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:recipfy/features/recipes/data/models/recipe_model.dart';
import 'package:recipfy/features/recipes/providers/recipe_provider.dart';
import 'package:recipfy/presentation/screens/favorite_screen.dart';
import 'package:recipfy/presentation/widgets/meal_type_selector.dart';
import 'package:recipfy/presentation/widgets/recipe_card.dart';

import 'profile_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _pageIndex = 1; // middle = home
  String selectedMeal = 'Dinner';

  @override
  Widget build(BuildContext context) {
    final recipesAsync = ref.watch(recipesProvider);

    final pages = [
      const FavoritesScreen(),
      _buildHomeContent(recipesAsync),
      const ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: pages[_pageIndex],

      bottomNavigationBar: CurvedNavigationBar(
        index: _pageIndex,
        height: 60,
        backgroundColor: Colors.transparent,
        color: Colors.green.shade300,
        buttonBackgroundColor: Colors.green,
        animationDuration: const Duration(milliseconds: 350),
        items: const [
          Icon(Icons.favorite, color: Colors.white),
          Icon(Icons.home, color: Colors.white),
          Icon(Icons.person, color: Colors.white),
        ],
        onTap: (index) {
          setState(() => _pageIndex = index);
        },
      ),
    );
  }

  // ---------------- HOME CONTENT ----------------

  Widget _buildHomeContent(AsyncValue<List<Recipe>> recipesAsync) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Let's cook something special!",
              style: GoogleFonts.lato(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 16),

          MealTypeSelector(
            selected: selectedMeal,
            onSelected: (value) {
              setState(() => selectedMeal = value);
            },
          ),

          const SizedBox(height: 20),

          Expanded(
            child: recipesAsync.when(
              loading: () => const Center(
                child: CircularProgressIndicator(color: Colors.green),
              ),
              error: (e, _) => Center(child: Text(e.toString())),
              data: (recipes) {
                final filtered = recipes.where((r) {
                  return r.mealType
                      .map((e) => e.toLowerCase())
                      .contains(selectedMeal.toLowerCase());
                }).toList();

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: filtered.length,
                  itemBuilder: (_, i) => RecipeCard(recipe: filtered[i]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
