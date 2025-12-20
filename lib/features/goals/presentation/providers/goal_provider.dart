import 'package:fitlife_pro/features/goals/data/models/goal_model.dart';
import 'package:fitlife_pro/features/goals/data/repositories/goal_repository.dart';
import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/core/services/api_service.dart';
import 'package:fitlife_pro/core/providers/condition_provider.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

// Repository Provider
final goalRepositoryProvider = Provider<GoalRepository>((ref) {
  final hiveService = HiveService();
  final apiService = ApiService();
  return GoalRepository(hiveService, apiService);
});

// Goal List Notifier
class GoalListNotifier extends Notifier<List<GoalModel>> {
  late GoalRepository _repository;

  @override
  List<GoalModel> build() {
     _repository = ref.read(goalRepositoryProvider);
     final condition = ref.watch(conditionProvider);
     _loadGoals(condition);
     return [];
  }

  Future<void> _loadGoals(String condition) async {
    await _repository.init();
    final goals = await _repository.getGoals(condition);
    state = goals;
  }

  Future<void> addGoal(GoalModel goal) async {
    await _repository.addGoal(goal);
    final currentCondition = ref.read(conditionProvider);
    if (goal.condition == currentCondition) {
      state = [...state, goal];
    }
  }

   Future<void> updateGoalProgress(String id, double progress) async {
    final index = state.indexWhere((g) => g.id == id);
    if (index != -1) {
      final goal = state[index];
      goal.currentValue = progress;
      if (goal.currentValue >= goal.targetValue) {
        goal.isCompleted = true;
      }
      await goal.save(); 
      
      state = [...state]; 
    }
  }

  Future<void> deleteGoal(String id) async {
    await _repository.deleteGoal(id);
    state = state.where((g) => g.id != id).toList();
  }
}

final goalListProvider = NotifierProvider<GoalListNotifier, List<GoalModel>>(GoalListNotifier.new);
