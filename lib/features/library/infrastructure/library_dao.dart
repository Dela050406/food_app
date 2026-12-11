import 'package:food_app/core/app_database.dart';
import 'package:food_app/features/home/domain/meal.dart';
import 'package:sqflite/sqflite.dart';

class LibraryDao {
  final AppDatabase appDatabase;

  const new({required this.appDatabase});

  Future<List<Meal>> getMeals() async {
    final Database database = await appDatabase.database;
    final maps = await database.query('library');

    return maps
        .map(
          (map) => Meal(
            id: map['id'] as String,
            title: map['title'] as String,
            category: map['category'] as String,
            image: map['image'] as String,
            area: map['area'] as String,
            instructions: map['instructions'] as String,
            cookedAt: map['cooked_at'] as String,
          ),
        )
        .toList();
  }

  Future<void> addMeal(Meal meal) async {
    final Database database = await appDatabase.database;
    await database.insert('library', {
      'id': meal.id,
      'title': meal.title,
      'category': meal.category,
      'image': meal.image,
      'area': meal.area,
      'instructions': meal.instructions,
      'cooked_at': DateTime.now().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> removeMeal(String id) async {
    final Database database = await appDatabase.database;
    await database.delete('library', where: 'id = ?', whereArgs: [id]);
  }
}
