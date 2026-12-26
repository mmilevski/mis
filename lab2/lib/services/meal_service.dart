import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';
import '../models/recipe.dart';

class MealService {
  MealService(this.client);
  final http.Client client;

  Future<List<Map<String, dynamic>>> _get(
    String endpoint, {
    Map<String, String>? params,
    String key = 'meals',
  }) async {
    final url = Uri.https(
      'www.themealdb.com',
      '/api/json/v1/1/$endpoint.php',
      params,
    );
    final response = await client.get(url).timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw http.ClientException('HTTP ${response.statusCode}', url);
    }
    final body =
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    if (!body.containsKey(key)) throw const FormatException('Missing data');
    final list = body[key] as List? ?? [];
    return list.cast<Map<String, dynamic>>();
  }

  Future<List<Category>> categories() async {
    final data = await _get('categories', key: 'categories');
    return data.map(Category.fromJson).toList();
  }

  Future<List<Meal>> meals(String category, [String query = '']) async {
    final term = query.trim();
    if (term.isEmpty) {
      final data = await _get('filter', params: {'c': category});
      return data.map(Meal.fromJson).toList();
    }
    // The name search is global. Only show results for the selected category.
    final data = await _get('search', params: {'s': term});
    return data
        .where((row) => row['strCategory'] == category)
        .map(Meal.fromJson)
        .toList();
  }

  Future<Recipe> recipe(String id) async {
    final data = await _get('lookup', params: {'i': id});
    return Recipe.fromJson(data.first);
  }

  Future<Recipe> randomRecipe() async {
    final data = await _get('random');
    return Recipe.fromJson(data.first);
  }
}
