import 'package:flutter/material.dart';
import 'package:recipes_app/models/category_model.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, required this.category});
  final Category category;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, "/meals", arguments: category);
      },
      child: Card(
        color: const Color.fromARGB(255, 244, 235, 230),
        shape: RoundedRectangleBorder(
          side: BorderSide(
            color: const Color.fromARGB(255, 244, 235, 230),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        elevation: 6,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              ClipOval(
                child: Image.network(
                  category.image,
                  height: 100,
                  width: 100,
                  fit: BoxFit.cover,
                ),
              ),

              SizedBox(width: 10),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        category.name,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              fontFamily: "Manrope",
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      Text(
                        category.description,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontFamily: "Manrope",
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
