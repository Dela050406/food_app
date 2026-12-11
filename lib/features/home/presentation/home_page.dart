import 'package:food_app/features/home/domain/meal.dart';
import 'package:food_app/features/home/presentation/meal_card.dart';
import 'package:food_app/features/home/presentation/meal_detail_page.dart';
import 'package:food_app/features/home/presentation/home_view_model.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.viewModel});
  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        if (viewModel.isLoading) {
          return Center(child: CircularProgressIndicator());
        }

        if (viewModel.errorMessage != null) {
          return Center(child: Text(viewModel.errorMessage!));
        }

        return ListView.builder(
          itemCount: viewModel.meals.length,
          itemBuilder: (context, index) {
            Meal meal = viewModel.meals[index];
            return GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      MealDetailPage(meal: meal, viewModel: viewModel),
                ),
              ),
              child: MealCard(meal: meal),
            );
          },
        );
      },
    );
  }
}
