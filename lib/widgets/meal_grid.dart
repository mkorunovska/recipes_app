import 'package:flutter/material.dart';
import 'package:recipes_app/models/meal_model.dart';
import 'package:recipes_app/widgets/meal_card.dart';

class MealGrid extends StatelessWidget {
  const MealGrid({super.key, required this.meals, required this.favoriteMeals, required this.toggleFavoriteStatus});
 
  final List<Meal> meals;
  final List<Meal> favoriteMeals;
  final void Function(Meal meal) toggleFavoriteStatus;

  bool _isFavorite(Meal meal) {
    return favoriteMeals.any((m) => m.id == meal.id);
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 4,
        crossAxisSpacing: 4,
        childAspectRatio: 0.6,
      ),
      itemCount: meals.length,
      physics: BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        final meal=meals[index];
        return MealCard(
          meal: meal, 
          isSelected: _isFavorite(meal),
          toggleFavoriteStatus: () => toggleFavoriteStatus(meal),
        );
      },
    );
  }
}
