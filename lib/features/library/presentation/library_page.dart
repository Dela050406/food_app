import 'package:food_app/features/home/domain/meal.dart';
import 'package:food_app/features/home/presentation/meal_card.dart';
import 'package:food_app/features/home/presentation/meal_detail_page.dart';
import 'package:food_app/features/home/presentation/home_view_model.dart';
import 'package:flutter/material.dart';

class LibraryPage extends StatelessWidget {
  const new({super.key, required this.viewModel});
  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        if (viewModel.library.isEmpty) {
          return Center(child: Text('Your library is empty'));
        }

        return ListView.builder(
          itemCount: viewModel.library.length,
          itemBuilder: (context, index) {
            Meal meal = viewModel.library[index];
            return GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      MealDetailPage(meal: meal, viewModel: viewModel),
                ),
              ),
              child: MealCard(
                meal: meal,
                onDelete: () => viewModel.toggleCooked(meal),
              ),
            );
          },
        );
      },
    );
  }
}
