import 'package:fitlife_pro/features/workout/data/models/workout_model.dart';
import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/core/services/api_service.dart';

import 'package:hive/hive.dart';

class WorkoutRepository {
  final HiveService _hiveService;
  final ApiService _apiService;
  static const String boxName = 'workouts';

  WorkoutRepository(this._hiveService, this._apiService);

  Future<void> init() async {
    if (!Hive.isAdapterRegistered(0)) {
       Hive.registerAdapter(WorkoutModelAdapter());
    }
    await _hiveService.openBox<WorkoutModel>(boxName);
  }

  Future<List<WorkoutModel>> getWorkouts() async {
    try {
      // Try fetching from API
      final data = await _apiService.get('workouts');
      final workouts = data.map((e) => WorkoutModel.fromMap(e)).toList();
      
      // Update Local Cache
      await _hiveService.clear<WorkoutModel>(boxName);
      for (var w in workouts) {
        await _hiveService.put<WorkoutModel>(boxName, w.id, w);
      }
      return workouts;
    } catch (e) {
      // Fallback to offline cache
      print("API Error: $e. Returning offline data.");
      return await _hiveService.getAll<WorkoutModel>(boxName);
    }
  }

  Future<void> addWorkout(WorkoutModel workout) async {
    // Save locally first (optimistic UI)
    await _hiveService.put<WorkoutModel>(boxName, workout.id, workout);
    
    try {
      await _apiService.post('workouts', workout.toMap());
    } catch (e) {
      print("Failed to sync add to API: $e");
      // Mark as unsynced in future
    }
  }

  Future<void> deleteWorkout(String id) async {
    await _hiveService.delete<WorkoutModel>(boxName, id);
    try {
      await _apiService.delete('workouts/$id');
    } catch (e) {
      print("Failed to sync delete to API: $e");
    }
  }
}
