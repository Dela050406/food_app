import 'package:food_app/features/home/domain/meal.dart';
import 'package:food_app/features/home/presentation/home_view_model.dart';
import 'package:flutter/material.dart';

class MealDetailPage extends StatelessWidget {
  const new({super.key, required this.meal, required this.viewModel});
  final Meal meal;
  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            expandedHeight: MediaQuery.of(context).size.height * 0.40,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: meal.id,
                child: Image.network(
                  meal.image,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 8,
            children: [
              Text(
                meal.title,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              Text('Category: ${meal.category}'),
              Text('Area: ${meal.area}'),
              Text(meal.instructions),
              ListenableBuilder(
                listenable: viewModel,
                builder: (context, child) {
                  final Meal? saved = viewModel.findInLibrary(meal.id);

                  return Column(
                    spacing: 8,
                    children: [
                      FilledButton.icon(
                        onPressed: () => viewModel.toggleCooked(meal),
                        icon: Icon(
                          saved != null
                              ? Icons.check_circle
                              : Icons.circle_outlined,
                        ),
                        label: Text(
                          saved != null ? 'Cooked (unmark)' : 'Mark as cooked',
                        ),
                      ),
                      if (saved != null)
                        Text('Cooked on ${saved.cookedAt!.split('T').first}'),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
