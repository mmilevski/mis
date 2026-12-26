import 'meal.dart';

class Ingredient {
  final String name;
  final String measure;

  const Ingredient(this.name, this.measure);
}

class Recipe {
  final Meal meal;
  final String category;
  final String area;
  final List<Ingredient> ingredients;
  final String instructions;
  final Uri? video;

  const Recipe({
    required this.meal,
    required this.category,
    required this.area,
    required this.ingredients,
    required this.instructions,
    this.video,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    String field(String key) => (json[key] as String? ?? '').trim();
    final items = <Ingredient>[];
    for (int i = 1; i <= 20; i++) {
      final name = field('strIngredient$i');
      if (name.isNotEmpty) {
        items.add(Ingredient(name, field('strMeasure$i')));
      }
    }
    final url = Uri.tryParse(field('strYoutube'));
    const hosts = {
      'www.youtube.com',
      'youtube.com',
      'm.youtube.com',
      'youtu.be',
    };
    return Recipe(
      meal: Meal.fromJson(json),
      category: field('strCategory'),
      area: field('strArea'),
      ingredients: items,
      instructions: field('strInstructions'),
      video: url != null && url.isScheme('https') && hosts.contains(url.host)
          ? url
          : null,
    );
  }
}
