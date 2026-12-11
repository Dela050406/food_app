import 'package:food_app/core/app_database.dart';
import 'package:food_app/features/library/application/get_library_use_case.dart';
import 'package:food_app/features/library/application/toggle_cooked_use_case.dart';
import 'package:food_app/features/library/domain/library_repository.dart';
import 'package:food_app/features/library/infrastructure/library_dao.dart';
import 'package:food_app/features/library/infrastructure/library_repository_impl.dart';
import 'package:food_app/features/home/application/get_meals_use_case.dart';
import 'package:food_app/features/home/domain/meal_repository.dart';
import 'package:food_app/features/home/infrastructure/meal_repository_impl.dart';
import 'package:food_app/features/home/infrastructure/remote/meal_api.dart';
import 'package:food_app/features/home/presentation/home_view_model.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());
  getIt.registerLazySingleton<LibraryDao>(
    () => LibraryDao(appDatabase: getIt<AppDatabase>()),
  );

  getIt.registerLazySingleton<LibraryRepository>(
    () => LibraryRepositoryImpl(dao: getIt<LibraryDao>()),
  );

  getIt.registerLazySingleton<GetLibraryUseCase>(
    () => GetLibraryUseCase(repository: getIt<LibraryRepository>()),
  );

  getIt.registerLazySingleton<ToggleCookedUseCase>(
    () => ToggleCookedUseCase(repository: getIt<LibraryRepository>()),
  );

  getIt.registerLazySingleton<MealApi>(() => MealApi());
  getIt.registerLazySingleton<MealRepository>(
    () => MealRepositoryImpl(api: getIt<MealApi>()),
  );
  getIt.registerLazySingleton<GetMealsUseCase>(
    () => GetMealsUseCase(repository: getIt<MealRepository>()),
  );
  getIt.registerLazySingleton<HomeViewModel>(
    () => HomeViewModel(
      getMeals: getIt<GetMealsUseCase>(),
      getLibrary: getIt<GetLibraryUseCase>(),
      toggleCookedMeal: getIt<ToggleCookedUseCase>(),
    ),
  );
}
