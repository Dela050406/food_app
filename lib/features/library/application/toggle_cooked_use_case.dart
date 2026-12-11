import 'package:food_app/features/home/domain/meal.dart';
import 'package:food_app/features/library/domain/library_repository.dart';

class ToggleCookedUseCase {
  final LibraryRepository repository;

  const new({required this.repository});

  Future<void> execute(Meal meal) async {
    final List<Meal> meals = await repository.getMeals();
    meals.any((item) => item.id == meal.id)
        ? await repository.removeMeal(meal.id)
        : await repository.addMeal(meal);
  }
}
