import 'package:flutter/material.dart';
import '../models/category.dart';

class CategoryCard extends StatelessWidget {
  final Category category;
  final VoidCallback onTap;

  const CategoryCard({super.key, required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) => Card(
        child: ListTile(
          leading: Image.network(category.image, width: 70),
          title: Text(category.name),
          subtitle: Text(category.description,
              maxLines: 2, overflow: TextOverflow.ellipsis),
          onTap: onTap,
        ),
      );
}
