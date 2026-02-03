import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const mealTypes = [
  'Dinner',
  'Lunch',
  'Breakfast',
  'Snack',
  'Beverage',
  'Side Dish',
  'Dessert',
];

class MealTypeSelector extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onSelected;

  const MealTypeSelector({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: mealTypes.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final type = mealTypes[index];
          final isActive = type == selected;

          return GestureDetector(
            onTap: () => onSelected(type),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: isActive ? Colors.green : Colors.green.shade100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                type,
                style: GoogleFonts.lato(
                  color: isActive ? Colors.white : Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
