import 'package:flutter/material.dart';
import 'package:recipes_app/models/meal_model.dart';
import 'package:recipes_app/widgets/meal_grid.dart';

class FavouritesPage extends StatelessWidget {
  const FavouritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favouriteMeals =
        ModalRoute.of(context)!.settings.arguments as List<Meal>;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Favourite Meals",
          style: TextStyle(fontFamily: "Manrope", fontWeight: FontWeight.bold),
        ),
      ),

      body: favouriteMeals.isEmpty
          ? const Center(child: Text("Add your favourite meal"))
          : Padding(
              padding: EdgeInsetsGeometry.all(8.0),
              child: MealGrid(
                meals: favouriteMeals,
                favoriteMeals: favouriteMeals,
                toggleFavoriteStatus: (_) {},
              ),
            ),
    );
  }
}
