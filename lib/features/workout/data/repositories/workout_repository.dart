import 'package:fitlife_pro/features/workout/data/models/workout_model.dart';
import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/core/services/firestore_service.dart';
import 'package:hive/hive.dart';

class WorkoutRepository {
  final HiveService _hiveService;
  final FirestoreService _firestoreService;
  static const String boxName = 'workouts';

  WorkoutRepository(this._hiveService, this._firestoreService);

  Future<void> init() async {
    // Register adapter and open box should be done in main or a global init
    if (!Hive.isAdapterRegistered(0)) {
       Hive.registerAdapter(WorkoutModelAdapter());
    }
    await _hiveService.openBox<WorkoutModel>(boxName);
  }

  Future<List<WorkoutModel>> getWorkouts() async {
    return await _hiveService.getAll<WorkoutModel>(boxName);
  }

  Future<void> addWorkout(WorkoutModel workout) async {
    await _hiveService.put<WorkoutModel>(boxName, workout.id, workout);
    // Attempt sync to Firestore here or let background sync handle it
  }

  Future<void> deleteWorkout(String id) async {
    await _hiveService.delete<WorkoutModel>(boxName, id);
    // Handle remote delete sync
  }

  // Sync logic can be added here
}
