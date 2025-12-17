import 'package:fitlife_pro/features/nutrition/data/models/meal_model.dart';
import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/core/services/api_service.dart';

import 'package:hive/hive.dart';

class NutritionRepository {
  final HiveService _hiveService;
  final ApiService _apiService;
  static const String boxName = 'meals';

  NutritionRepository(this._hiveService, this._apiService);

  Future<void> init() async {
    if (!Hive.isAdapterRegistered(1)) {
       Hive.registerAdapter(MealModelAdapter());
    }
    await _hiveService.openBox<MealModel>(boxName);
  }

  Future<List<MealModel>> getMeals() async {
    try {
      final data = await _apiService.get('meals');
      final meals = data.map((e) => MealModel.fromMap(e)).toList();
      
      await _hiveService.clear<MealModel>(boxName);
      for (var m in meals) {
        await _hiveService.put<MealModel>(boxName, m.id, m);
      }
      return meals;
    } catch (e) {
      print("API Error (Meals): $e");
      return await _hiveService.getAll<MealModel>(boxName);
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

  Future<void> deleteMeal(String id) async {
    await _hiveService.delete<MealModel>(boxName, id);
    try {
      await _apiService.delete('meals/$id');
    } catch (e) {
      print("Failed to sync delete meal: $e");
    }
  }
}
