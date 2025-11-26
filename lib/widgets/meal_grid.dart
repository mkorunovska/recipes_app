import 'package:flutter/material.dart';
import 'package:recipes_app/models/meal_model.dart';
import 'package:recipes_app/widgets/meal_card.dart';

class MealGrid extends StatefulWidget {
  const MealGrid({super.key, required this.meal});
  final List<Meal> meal;

  @override
  State<MealGrid> createState() => _MealGridState();
}

class _MealGridState extends State<MealGrid> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 4,
        crossAxisSpacing: 4,
        childAspectRatio: 200/244
      ),
      itemCount: widget.meal.length,
      physics: BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        return MealCard(meal: widget.meal[index]);
      },
    );

  }
}