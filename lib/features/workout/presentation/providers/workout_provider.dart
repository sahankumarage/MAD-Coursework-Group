import 'package:fitlife_pro/features/workout/data/models/workout_model.dart';
import 'package:fitlife_pro/features/workout/data/repositories/workout_repository.dart';
import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/core/services/firestore_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Repository Provider
final workoutRepositoryProvider = Provider<WorkoutRepository>((ref) {
  final hiveService = HiveService();
  final firestoreService = FirestoreService();
  return WorkoutRepository(hiveService, firestoreService);
});

// Workout List Notifier
class WorkoutListNotifier extends Notifier<List<WorkoutModel>> {
  late final WorkoutRepository _repository;

  @override
  List<WorkoutModel> build() {
    _repository = ref.read(workoutRepositoryProvider);
    _loadWorkouts();
    return [];
  }

  Future<void> _loadWorkouts() async {
    await _repository.init();
    final workouts = await _repository.getWorkouts();
    state = workouts;
  }

  Future<void> addWorkout(WorkoutModel workout) async {
    await _repository.addWorkout(workout);
    state = [...state, workout];
  }

  Future<void> deleteWorkout(String id) async {
    await _repository.deleteWorkout(id);
    state = state.where((w) => w.id != id).toList();
  }
}

final workoutListProvider = NotifierProvider<WorkoutListNotifier, List<WorkoutModel>>(WorkoutListNotifier.new);
