// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:recipfy/features/recipes/providers/recipe_provider.dart';

// class HomeScreen extends ConsumerWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final recipesAsync = ref.watch(recipesProvider);

//     return Scaffold(
//       appBar: AppBar(title: const Text('Recipes')),
//       body: recipesAsync.when(
//         loading: () => const Center(child: CircularProgressIndicator()),
//         error: (error, _) => Center(child: Text(error.toString())),
//         data: (recipes) => ListView.builder(
//           itemCount: recipes.length,
//           itemBuilder: (context, index) {
//             final recipe = recipes[index];
//             return ListTile(
//               leading: Image.network(recipe.image, width: 60),
//               title: Text(recipe.name),
//               subtitle: Text(recipe.cuisine),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
