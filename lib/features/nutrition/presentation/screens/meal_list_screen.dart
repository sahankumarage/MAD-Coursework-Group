import 'package:fitlife_pro/features/nutrition/presentation/providers/nutrition_provider.dart';
import 'package:fitlife_pro/features/nutrition/presentation/screens/add_meal_screen.dart';
import 'package:fitlife_pro/features/nutrition/data/models/meal_model.dart'; // Import Model
import 'package:fitlife_pro/features/nutrition/presentation/screens/edit_meal_screen.dart'; // Import Edit Screen
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class MealListScreen extends ConsumerWidget {
  const MealListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meals = ref.watch(mealListProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nutrition Tracker'),
      ),
      body: meals.isEmpty
          ? Center(child: Text("No meals added yet.", style: theme.textTheme.bodyLarge))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: meals.length,
              itemBuilder: (context, index) {
                final meal = meals[index];
                return _MealCard(meal: meal, ref: ref);
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddMealScreen()),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text("Add Meal"),
      ),
    );
  }
}

class _MealCard extends StatelessWidget {
  final MealModel meal;
  final WidgetRef ref;

  const _MealCard({required this.meal, required this.ref});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.1) : Colors.grey.withValues(alpha: 0.1),
          width: 1,
        ),
        boxShadow: [
           BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0), // Increased padding
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.1), // Green tint
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.restaurant, color: theme.colorScheme.primary), // Green Icon
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(meal.name, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(
                    "${meal.calories} KCal",
                    style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
             // Edit Icon
             IconButton(
               icon: const Icon(Icons.edit_outlined),
               onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => EditMealScreen(meal: meal)),
                  );
               },
             ),
             IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.grey),
              onPressed: () {
                 ref.read(mealListProvider.notifier).deleteMeal(meal.id);
              },
            ),
          ],
        ),
      ),
    );
  }
}
