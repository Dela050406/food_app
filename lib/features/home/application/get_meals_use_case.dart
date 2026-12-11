import 'package:food_app/features/home/domain/meal.dart';
import 'package:food_app/features/home/domain/meal_repository.dart';

class GetMealsUseCase {
  final MealRepository repository;

  const new({required this.repository});

  Future<List<Meal>> execute() async {
    return await repository.getMeals();
  }
}
