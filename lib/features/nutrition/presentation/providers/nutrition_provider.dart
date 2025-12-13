import 'package:fitlife_pro/features/nutrition/data/models/meal_model.dart';
import 'package:fitlife_pro/features/nutrition/data/repositories/nutrition_repository.dart';
import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/core/services/firestore_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Repository Provider
final nutritionRepositoryProvider = Provider<NutritionRepository>((ref) {
  final hiveService = HiveService();
  final firestoreService = FirestoreService();
  return NutritionRepository(hiveService, firestoreService);
});

// Meal List Notifier
class MealListNotifier extends Notifier<List<MealModel>> {
  late final NutritionRepository _repository;

  @override
  List<MealModel> build() {
    _repository = ref.read(nutritionRepositoryProvider);
    _loadMeals();
    return [];
  }

  Future<void> _loadMeals() async {
    await _repository.init();
    final meals = await _repository.getMeals();
    state = meals;
  }

  Future<void> addMeal(MealModel meal) async {
    await _repository.addMeal(meal);
    state = [...state, meal];
  }

  Future<void> deleteMeal(String id) async {
    await _repository.deleteMeal(id);
    state = state.where((m) => m.id != id).toList();
  }
}

final mealListProvider = NotifierProvider<MealListNotifier, List<MealModel>>(MealListNotifier.new);
