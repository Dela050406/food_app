import 'package:food_app/features/home/domain/meal.dart';
import 'package:food_app/features/library/domain/library_repository.dart';
import 'package:food_app/features/library/infrastructure/library_dao.dart';

class LibraryRepositoryImpl implements LibraryRepository {
  final LibraryDao dao;

  const new({required this.dao});

  @override
  Future<List<Meal>> getMeals() {
    return dao.getMeals();
  }

  @override
  Future<void> addMeal(Meal meal) {
    return dao.addMeal(meal);
  }

  @override
  Future<void> removeMeal(String id) {
    return dao.removeMeal(id);
  }
}
