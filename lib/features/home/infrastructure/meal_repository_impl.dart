import 'package:food_app/features/home/domain/meal.dart';
import 'package:food_app/features/home/domain/meal_repository.dart';
import 'package:food_app/features/home/infrastructure/remote/meal_api.dart';

class MealRepositoryImpl implements MealRepository {
  final MealApi api;

  const new({required this.api});

  @override
  Future<List<Meal>> getMeals() async {
    final dtos = await api.getMeals();

    return dtos
        .map(
          (dto) => Meal(
            id: dto.id,
            title: dto.title,
            category: dto.category,
            image: dto.image,
            area: dto.area,
            instructions: dto.instructions,
          ),
        )
        .toList();
  }
}
