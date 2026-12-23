import 'package:flutter/material.dart';
import '../models/category.dart';
import '../services/meal_service.dart';
import '../widgets/category_card.dart';
import '../widgets/search_field.dart';
import 'meals_screen.dart';
import 'recipe_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  late final Future<List<Category>> _categories = MealService.getCategories();
  String _query = '';

  void _open(Widget screen) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => screen));

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Категории'),
          actions: [
            IconButton(
              icon: const Icon(Icons.shuffle),
              tooltip: 'Рандом рецепт на денот',
              onPressed: () => _open(
                  RecipeScreen(recipe: MealService.getRandomRecipe())),
            ),
          ],
        ),
        body: Column(
          children: [
            SearchField(
              hint: 'Пребарај категорија',
              onChanged: (value) => setState(() => _query = value),
            ),
            Expanded(
              child: FutureBuilder<List<Category>>(
                future: _categories,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return const Center(child: Text('Грешка при вчитување'));
                  }
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final list = snapshot.data!
                      .where((c) =>
                          c.name.toLowerCase().contains(_query.toLowerCase()))
                      .toList();
                  return ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (_, i) => CategoryCard(
                      category: list[i],
                      onTap: () => _open(MealsScreen(category: list[i].name)),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      );
}
