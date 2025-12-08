import 'package:flutter/material.dart';
import 'package:recipes_app/models/meal_model.dart';

class MealCard extends StatelessWidget {
  const MealCard({super.key, required this.meal, required this.isSelected, required this.toggleFavoriteStatus});

  final Meal meal;
  final bool isSelected;
  final VoidCallback toggleFavoriteStatus;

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
          side: BorderSide(
            color: const Color.fromARGB(255, 232, 221, 207),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        elevation: 6,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              Expanded(
                child: Image.network(
                  meal.image,
                  scale: 1.2,
                  fit: BoxFit.cover,
                ),
              ),
              Divider(),
              Text(
                meal.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.titleMedium?.copyWith(
                  fontFamily: "Manrope",
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: [
                  Text(
                    "Add to favorites",
                    style: theme.bodyMedium?.copyWith(fontFamily: "Manrope"),
                  ),
                  Expanded(
                    child: IconButton(
                      onPressed: toggleFavoriteStatus,
                      icon: Icon(
                        isSelected ? Icons.favorite : Icons.favorite_border_rounded,
                        size: 17,
                        color: isSelected ? const Color.fromARGB(255, 123, 30, 23) : Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
