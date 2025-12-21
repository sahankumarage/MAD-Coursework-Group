import 'package:fitlife_pro/features/nutrition/data/models/meal_model.dart';
import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/core/services/api_service.dart';

import 'package:hive/hive.dart';

class NutritionRepository {
  final HiveService _hiveService;
  final ApiService _apiService;
  static const String boxName = 'meals_v2';

  NutritionRepository(this._hiveService, this._apiService);

  Future<void> init() async {
    if (!Hive.isAdapterRegistered(1)) {
       Hive.registerAdapter(MealModelAdapter());
    }
    await _hiveService.openBox<MealModel>(boxName);
  }

  Future<List<MealModel>> getMeals([String condition = 'General']) async {
    try {
      final data = await _apiService.get('meals?condition=$condition');
      final meals = data.map((e) => MealModel.fromMap(e)).toList();
      
      // Update Local Cache
      for (var m in meals) {
        await _hiveService.put<MealModel>(boxName, m.id, m);
      }
      return meals;
    } catch (e) {
      print("API Error (Meals): $e");
      final all = await _hiveService.getAll<MealModel>(boxName);
      return all.where((e) => e.condition == condition).toList();
    }
  }

  Future<void> addMeal(MealModel meal) async {
    await _hiveService.put<MealModel>(boxName, meal.id, meal);
    try {
      await _apiService.post('meals', meal.toMap());
    } catch (e) {
      print("Failed to sync add meal: $e");
    }
  }

  Future<void> updateMeal(MealModel meal) async {
    await _hiveService.put<MealModel>(boxName, meal.id, meal);
    try {
      await _apiService.put('meals/${meal.id}', meal.toMap());
    } catch (e) {
      print("Failed to sync update meal: $e");
    }
  }

  Future<void> deleteMeal(String id) async {
    await _hiveService.delete<MealModel>(boxName, id);
    try {
      await _apiService.delete('meals/$id');
    } catch (e) {
      print("Failed to sync delete meal: $e");
    }
  }
}
