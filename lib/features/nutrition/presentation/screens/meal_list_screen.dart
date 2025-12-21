import 'package:fitlife_pro/features/nutrition/presentation/providers/nutrition_provider.dart';
import 'package:fitlife_pro/features/nutrition/presentation/screens/add_meal_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class MealListScreen extends ConsumerWidget {
  const MealListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meals = ref.watch(mealListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Nutrition Tracker')),
      body: meals.isEmpty
          ? const Center(child: Text("No meals added yet."))
          : ListView.builder(
              itemCount: meals.length,
              itemBuilder: (context, index) {
                final meal = meals[index];
                return Dismissible(
                  key: Key(meal.id),
                  background: Container(color: Colors.red),
                  onDismissed: (_) {
                    ref.read(mealListProvider.notifier).deleteMeal(meal.id);
                  },
                  child: Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: ListTile(
                      title: Text(
                        meal.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        "${meal.calories} KCal • ${DateFormat.yMMMd().format(meal.date)}",
                      ),
                      trailing: const Icon(Icons.restaurant),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddMealScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
