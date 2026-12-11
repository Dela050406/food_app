import 'package:food_app/features/home/domain/meal.dart';

abstract class MealRepository {
  Future<List<Meal>> getMeals();
}
