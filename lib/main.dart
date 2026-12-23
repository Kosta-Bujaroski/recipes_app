import 'package:flutter/material.dart';
import 'screens/categories_screen.dart';

void main() => runApp(const RecipesApp());

class RecipesApp extends StatelessWidget {
  const RecipesApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Рецепти',
        theme: ThemeData(colorSchemeSeed: Colors.green),
        home: const CategoriesScreen(),
      );
}
