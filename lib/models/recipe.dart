class Recipe {
  final String name, image, instructions, youtube;
  final List<String> ingredients;

  Recipe.fromJson(Map<String, dynamic> json)
      : name = json['strMeal'] ?? '',
        image = json['strMealThumb'] ?? '',
        instructions = json['strInstructions'] ?? '',
        youtube = json['strYoutube'] ?? '',
        ingredients = [
          for (var i = 1; i <= 20; i++)
            if ((json['strIngredient$i'] ?? '').toString().trim().isNotEmpty)
              '${json['strIngredient$i']} - ${json['strMeasure$i'] ?? ''}'
        ];
}
