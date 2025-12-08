import 'package:flutter/material.dart';
import 'package:recipes_app/models/category_model.dart';
import 'package:recipes_app/widgets/category_card.dart';

class CategoryList extends StatefulWidget {
  const CategoryList({super.key, required this.category});
  final List<Category> category;

  @override
  State<CategoryList> createState() => _CategoryListState();
}

class _CategoryListState extends State<CategoryList> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: widget.category.length,
      physics: BouncingScrollPhysics(),
      itemBuilder: (context, int index) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: CategoryCard(category: widget.category[index]),
        );
      },
    );
  }
}
