import 'package:fitlife_pro/features/nutrition/data/models/meal_model.dart';
import 'package:fitlife_pro/features/nutrition/data/repositories/nutrition_repository.dart';
import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/core/services/api_service.dart';
import 'package:fitlife_pro/core/providers/condition_provider.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

// Repository Provider
final nutritionRepositoryProvider = Provider<NutritionRepository>((ref) {
  final hiveService = HiveService();
  final apiService = ApiService();
  return NutritionRepository(hiveService, apiService);
});

// Meal List Notifier
class MealListNotifier extends Notifier<List<MealModel>> {
  late NutritionRepository _repository;

  @override
  List<MealModel> build() {
    _repository = ref.read(nutritionRepositoryProvider);
    final condition = ref.watch(conditionProvider);
    _loadMeals(condition);
    return [];
  }

  Future<void> _loadMeals(String condition) async {
    await _repository.init();
    final meals = await _repository.getMeals(condition);
    state = meals;
  }

  Future<void> addMeal(MealModel meal) async {
    await _repository.addMeal(meal);
    final currentCondition = ref.read(conditionProvider);
    if (meal.condition == currentCondition) {
      state = [...state, meal];
    }
  }

  Future<void> updateMeal(MealModel meal) async {
    await _repository.updateMeal(meal);
    state = [
      for (final m in state)
        if (m.id == meal.id) meal else m
    ];
  }

  Future<void> deleteMeal(String id) async {
    await _repository.deleteMeal(id);
    state = state.where((m) => m.id != id).toList();
  }
}

final mealListProvider = NotifierProvider<MealListNotifier, List<MealModel>>(MealListNotifier.new);
