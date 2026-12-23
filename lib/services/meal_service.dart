import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';
import '../models/recipe.dart';

class MealService {
  static const _base = 'https://www.themealdb.com/api/json/v1/1';

  static Future<List<dynamic>> _get(String path, [String key = 'meals']) async {
    final res = await http.get(Uri.parse('$_base/$path'));
    if (res.statusCode != 200) throw Exception('Грешка при вчитување');
    return jsonDecode(res.body)[key] ?? [];
  }

  static Future<List<Category>> getCategories() async =>
      (await _get('categories.php', 'categories'))
          .map((c) => Category.fromJson(c))
          .toList();

  static Future<List<Meal>> getMeals(String category) async =>
      (await _get('filter.php?c=${Uri.encodeQueryComponent(category)}'))
          .map((m) => Meal.fromJson(m))
          .toList();

  static Future<List<Meal>> searchMeals(String query, String category) async =>
      (await _get('search.php?s=${Uri.encodeQueryComponent(query)}'))
          .where((m) => m['strCategory'] == category)
          .map((m) => Meal.fromJson(m))
          .toList();

  static Future<Recipe> getRecipe(String id) async =>
      Recipe.fromJson((await _get('lookup.php?i=$id')).first);

  static Future<Recipe> getRandomRecipe() async =>
      Recipe.fromJson((await _get('random.php')).first);
}
