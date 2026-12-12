import 'package:flutter_test/flutter_test.dart';
import 'package:spoonful/models/meal.dart';

void main() {
  test('Meal.fromJson keeps ingredients and skips empty ones', () {
    final meal = Meal.fromJson({
      'idMeal': '52772',
      'strMeal': 'Teriyaki Chicken Casserole',
      'strMealThumb': '',
      'strIngredient1': 'soy sauce',
      'strMeasure1': '3/4 cup',
      'strIngredient2': '',
      'strMeasure2': '',
    });

    expect(meal.name, 'Teriyaki Chicken Casserole');
    expect(meal.ingredients, ['3/4 cup soy sauce']);
  });
}
