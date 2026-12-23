class Meal {
  final String id, name, image;

  Meal.fromJson(Map<String, dynamic> json)
      : id = json['idMeal'] ?? '',
        name = json['strMeal'] ?? '',
        image = json['strMealThumb'] ?? '';
}
