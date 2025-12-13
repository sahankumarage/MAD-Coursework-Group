import 'package:fitlife_pro/features/nutrition/data/models/meal_model.dart';
import 'package:fitlife_pro/core/services/hive_service.dart';
import 'package:fitlife_pro/core/services/firestore_service.dart';
import 'package:hive/hive.dart';

class NutritionRepository {
  final HiveService _hiveService;
  final FirestoreService _firestoreService;
  static const String boxName = 'meals';

  NutritionRepository(this._hiveService, this._firestoreService);

  Future<void> init() async {
    if (!Hive.isAdapterRegistered(1)) {
       Hive.registerAdapter(MealModelAdapter());
    }
    await _hiveService.openBox<MealModel>(boxName);
  }

  Future<List<MealModel>> getMeals() async {
    return await _hiveService.getAll<MealModel>(boxName);
  }

  Future<void> addMeal(MealModel meal) async {
    await _hiveService.put<MealModel>(boxName, meal.id, meal);
  }

  Future<void> deleteMeal(String id) async {
    await _hiveService.delete<MealModel>(boxName, id);
  }
}
