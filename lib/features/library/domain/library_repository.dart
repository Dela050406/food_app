import 'package:food_app/features/home/domain/meal.dart';

abstract class LibraryRepository {
  Future<List<Meal>> getMeals();
  Future<void> addMeal(Meal meal);
  Future<void> removeMeal(String id);
}
