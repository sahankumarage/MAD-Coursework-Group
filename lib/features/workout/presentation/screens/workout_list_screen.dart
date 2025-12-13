import 'package:fitlife_pro/features/workout/data/models/workout_model.dart';
import 'package:fitlife_pro/features/workout/presentation/providers/workout_provider.dart';
import 'package:fitlife_pro/features/workout/presentation/screens/add_workout_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class WorkoutListScreen extends ConsumerWidget {
  const WorkoutListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workouts = ref.watch(workoutListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Workout Plans'),
      ),
      body: workouts.isEmpty
          ? const Center(child: Text("No workouts added yet."))
          : ListView.builder(
              itemCount: workouts.length,
              itemBuilder: (context, index) {
                final workout = workouts[index];
                return Dismissible(
                  key: Key(workout.id),
                  background: Container(color: Colors.red),
                  onDismissed: (_) {
                    ref.read(workoutListProvider.notifier).deleteWorkout(workout.id);
                  },
                  child: Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: ListTile(
                      title: Text(workout.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(
                          "${workout.durationMinutes} mins • ${DateFormat.yMMMd().format(workout.date)}"),
                      trailing: const Icon(Icons.fitness_center),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddWorkoutScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
