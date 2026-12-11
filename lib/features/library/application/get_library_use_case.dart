import 'package:food_app/features/home/domain/meal.dart';
import 'package:food_app/features/library/domain/library_repository.dart';

class GetLibraryUseCase {
  final LibraryRepository repository;

  const new({required this.repository});

  Future<List<Meal>> execute() {
    return repository.getMeals();
  }
}
