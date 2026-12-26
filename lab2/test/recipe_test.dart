import 'package:flutter_test/flutter_test.dart';
import 'package:vkusno/models/recipe.dart';

void main() {
  test(
    'Ingredient indices stay paired, including missing values and slot 20',
    () {
      final recipe = Recipe.fromJson({
        'idMeal': '7',
        'strMeal': 'Salad',
        'strIngredient1': ' Salt ',
        'strIngredient2': ' ',
        'strMeasure2': 'orphan',
        'strIngredient3': null,
        'strIngredient20': 'Oil',
        'strMeasure20': ' 1 tsp ',
        'strYoutube': 'https://example.org/?youtube.com',
      });
      expect(recipe.ingredients.map((i) => i.name), ['Salt', 'Oil']);
      expect(recipe.ingredients.map((i) => i.measure), ['', '1 tsp']);
      expect(recipe.video, isNull);
    },
  );
}
