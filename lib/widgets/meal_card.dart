import 'package:flutter/material.dart';
import 'package:recipes_app/models/meal_model.dart';

class MealCard extends StatelessWidget {
  const MealCard({super.key, required this.meal});

  final Meal meal;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, "/details", arguments: meal);
      },
      child: Card(
        color: const Color.fromARGB(255, 244, 235, 230),
        shape: RoundedRectangleBorder(
          side: BorderSide(color: const Color.fromARGB(255, 232, 221, 207), width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
        elevation: 6,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              Expanded(child: Image.network(meal.image, scale: 1.2,)),
              Divider(),
              Text(
                meal.name, 
                style: theme.titleMedium?.copyWith(fontFamily: "Manrope", fontWeight: FontWeight.bold)
              ),
            ],
          ),
        ),
      ),
    );
  }
}