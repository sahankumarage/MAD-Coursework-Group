import 'package:fitlife_pro/features/goals/data/models/goal_model.dart';
import 'package:fitlife_pro/features/goals/data/repositories/goal_repository.dart';
import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/core/services/firestore_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Repository Provider
final goalRepositoryProvider = Provider<GoalRepository>((ref) {
  final hiveService = HiveService();
  final firestoreService = FirestoreService();
  return GoalRepository(hiveService, firestoreService);
});

// Goal List Notifier
class GoalListNotifier extends Notifier<List<GoalModel>> {
  late final GoalRepository _repository;

  @override
  List<GoalModel> build() {
     _repository = ref.read(goalRepositoryProvider);
     _loadGoals();
     return [];
  }

  Future<void> _loadGoals() async {
    await _repository.init();
    final goals = await _repository.getGoals();
    state = goals;
  }

  Future<void> addGoal(GoalModel goal) async {
    await _repository.addGoal(goal);
    state = [...state, goal];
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
