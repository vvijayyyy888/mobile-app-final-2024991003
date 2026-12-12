import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

/// Every call to TheMealDB lives in this class. Screens never use http directly.
class MealApi {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  /// Sends a GET request and returns the decoded JSON.
  /// Throws an Exception if there is no internet or the server fails;
  /// the screens catch it and show an error with a Retry button.
  Future<Map<String, dynamic>> _get(String path) async {
    final response = await http
        .get(Uri.parse('$baseUrl/$path'))
        .timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw Exception('Server error (${response.statusCode})');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  /// Turns the "meals" list into Meal objects.
  /// TheMealDB returns {"meals": null} when nothing is found, so check for null.
  List<Meal> _mealsFrom(Map<String, dynamic> data) {
    final List? list = data['meals'];
    if (list == null) return [];
    return list.map((json) => Meal.fromJson(json)).toList();
  }

  Future<List<Category>> fetchCategories() async {
    final data = await _get('categories.php');
    final List list = data['categories'] ?? [];
    return list.map((json) => Category.fromJson(json)).toList();
  }

  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final data = await _get('filter.php?c=${Uri.encodeQueryComponent(category)}');
    return _mealsFrom(data);
  }

  /// Returns null if no meal has this id.
  Future<Meal?> fetchMealById(String id) async {
    final meals = _mealsFrom(await _get('lookup.php?i=$id'));
    return meals.isEmpty ? null : meals.first;
  }

  Future<List<Meal>> searchMeals(String query) async {
    final data = await _get('search.php?s=${Uri.encodeQueryComponent(query)}');
    return _mealsFrom(data);
  }

  /// Optional extension: Random Meal button.
  Future<Meal?> fetchRandomMeal() async {
    final meals = _mealsFrom(await _get('random.php'));
    return meals.isEmpty ? null : meals.first;
  }
}
