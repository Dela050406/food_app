import 'package:food_app/features/home/domain/meal.dart';
import 'package:flutter/material.dart';

class MealCard extends StatelessWidget {
  const new({super.key, required this.meal, this.onDelete});
  final Meal meal;

  /// Only the library sends it, to show the delete button
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Hero(
                tag: meal.id,
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  child: Image.network(
                    meal.image,
                    width: double.infinity,
                    height: 240,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              if (onDelete != null)
                Align(
                  alignment: AlignmentGeometry.topEnd,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: IconButton.filledTonal(
                      onPressed: onDelete,
                      icon: Icon(Icons.delete),
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(meal.title, style: TextStyle(fontWeight: FontWeight.bold)),
                Text(meal.category),
                Text('${meal.area}'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
