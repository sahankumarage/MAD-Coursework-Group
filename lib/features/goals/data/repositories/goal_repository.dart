import 'package:fitlife_pro/features/goals/data/models/goal_model.dart';
import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/core/services/firestore_service.dart';
import 'package:hive/hive.dart';

class GoalRepository {
  final HiveService _hiveService;
  final FirestoreService _firestoreService;
  static const String boxName = 'goals';

  GoalRepository(this._hiveService, this._firestoreService);

  Future<void> init() async {
     if (!Hive.isAdapterRegistered(3)) {
      Hive.registerAdapter(GoalModelAdapter());
    }
    await _hiveService.openBox<GoalModel>(boxName);
  }

  Future<List<GoalModel>> getGoals() async {
    return await _hiveService.getAll<GoalModel>(boxName);
  }

  Future<void> addGoal(GoalModel goal) async {
    await _hiveService.put<GoalModel>(boxName, goal.id, goal);
  }

  Future<void> updateGoal(GoalModel goal) async {
     await _hiveService.put<GoalModel>(boxName, goal.id, goal);
  }

  Future<void> deleteGoal(String id) async {
    await _hiveService.delete<GoalModel>(boxName, id);
  }
}
