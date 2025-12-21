import 'package:fitlife_pro/features/goals/data/models/goal_model.dart';
import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/core/services/api_service.dart';

import 'package:hive/hive.dart';

class GoalRepository {
  final HiveService _hiveService;
  final ApiService _apiService;
  static const String boxName = 'goals_v2';

  GoalRepository(this._hiveService, this._apiService);

  Future<void> init() async {
     if (!Hive.isAdapterRegistered(3)) {
      Hive.registerAdapter(GoalModelAdapter());
    }
    await _hiveService.openBox<GoalModel>(boxName);
  }

  Future<List<GoalModel>> getGoals([String condition = 'General']) async {
    try {
      final data = await _apiService.get('goals?condition=$condition');
      final goals = data.map((e) => GoalModel.fromMap(e)).toList();

      for (var g in goals) {
        await _hiveService.put<GoalModel>(boxName, g.id, g);
      }
      return goals;
    } catch (e) {
      print("API Error (Goals): $e");
      final all = await _hiveService.getAll<GoalModel>(boxName);
      return all.where((e) => e.condition == condition).toList();
    }
  }

  Future<void> addGoal(GoalModel goal) async {
    await _hiveService.put<GoalModel>(boxName, goal.id, goal);
    try {
      await _apiService.post('goals', goal.toMap());
    } catch (e) {
      print("Failed to sync add goal: $e");
    }
  }

  Future<void> updateGoal(GoalModel goal) async {
     await _hiveService.put<GoalModel>(boxName, goal.id, goal);
     try {
       await _apiService.put('goals/${goal.id}', goal.toMap());
     } catch (e) {
       print("Failed to sync update goal: $e");
     }
  }

  Future<void> deleteGoal(String id) async {
    await _hiveService.delete<GoalModel>(boxName, id);
    try {
      await _apiService.delete('goals/$id');
    } catch (e) {
       print("Failed to sync delete goal: $e");
    }
  }
}
