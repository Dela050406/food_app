import 'package:food_app/features/home/application/get_meals_use_case.dart';
import 'package:food_app/features/home/domain/meal.dart';
import 'package:food_app/features/library/application/get_library_use_case.dart';
import 'package:food_app/features/library/application/toggle_cooked_use_case.dart';
import 'package:flutter/material.dart';

class HomeViewModel extends ChangeNotifier {
  final GetMealsUseCase getMeals;
  final GetLibraryUseCase getLibrary;
  final ToggleCookedUseCase toggleCookedMeal;

  new({
    required this.getMeals,
    required this.getLibrary,
    required this.toggleCookedMeal,
  }) {
    loadMeals();
  }

  List<Meal> meals = [];
  List<Meal> library = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> loadMeals() async {
    isLoading = true;
    notifyListeners();

    // The library is local, so it loads even without internet
    library = await getLibrary.execute();

    try {
      meals = await getMeals.execute();
      errorMessage = null;
    } catch (e) {
      errorMessage = 'Could not load the meals';
    }

    isLoading = false;
    notifyListeners();
  }

  /// Returns the saved meal, or null if it has not been read
  Meal? findInLibrary(String id) {
    return library.where((meal) => meal.id == id).firstOrNull;
  }

  Future<void> toggleCooked(Meal meal) async {
    await toggleCookedMeal.execute(meal);
    library = await getLibrary.execute();
    notifyListeners();
  }
}
