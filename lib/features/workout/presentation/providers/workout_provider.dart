import 'package:fitlife_pro/features/workout/data/models/workout_model.dart';
import 'package:fitlife_pro/features/workout/data/repositories/workout_repository.dart';
import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/core/services/api_service.dart';
import 'package:fitlife_pro/core/providers/condition_provider.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

// Repository Provider
final workoutRepositoryProvider = Provider<WorkoutRepository>((ref) {
  final hiveService = HiveService();
  final apiService = ApiService();
  return WorkoutRepository(hiveService, apiService);
});

// Workout List Notifier
class WorkoutListNotifier extends Notifier<List<WorkoutModel>> {
  late WorkoutRepository _repository;

  @override
  List<WorkoutModel> build() {
    _repository = ref.read(workoutRepositoryProvider);
    final condition = ref.watch(conditionProvider);
    _loadWorkouts(condition);
    return [];
  }

  Future<void> _loadWorkouts(String condition) async {
    await _repository.init();
    final workouts = await _repository.getWorkouts(condition);
    state = workouts;
  }

  Future<void> addWorkout(WorkoutModel workout) async {
    await _repository.addWorkout(workout);
    final currentCondition = ref.read(conditionProvider);
    if (workout.condition == currentCondition) {
      state = [...state, workout];
    }
  }

  Future<void> updateWorkout(WorkoutModel workout) async {
    await _repository.updateWorkout(workout);
    state = [
      for (final w in state)
        if (w.id == workout.id) workout else w
    ];
  }

  Future<void> deleteWorkout(String id) async {
    await _repository.deleteWorkout(id);
    state = state.where((w) => w.id != id).toList();
  }
}

final workoutListProvider = NotifierProvider<WorkoutListNotifier, List<WorkoutModel>>(WorkoutListNotifier.new);
