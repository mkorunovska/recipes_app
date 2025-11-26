import 'package:flutter/material.dart';
import 'package:recipes_app/models/category_model.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, required this.category});

  final Category category;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, "/meals", arguments: category);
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
              Expanded(child: Image.network(category.image, scale: 1.2,)),
              Divider(),
              Text(
                category.name, 
                style: theme.titleMedium?.copyWith(fontFamily: "Manrope", fontWeight: FontWeight.bold)
              ),
              Text(
                category.description, 
                style: theme.bodySmall?.copyWith(fontFamily: "Manrope", fontWeight: FontWeight.bold),
                 overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}