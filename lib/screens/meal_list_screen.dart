import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/error_view.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

/// Shows the meals in one category. Opened from the Home grid.
class MealListScreen extends StatefulWidget {
  final String categoryName; // passed in from HomeScreen

  const MealListScreen({super.key, required this.categoryName});

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  final MealApi _api = MealApi();

  List<Meal> _meals = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  Future<void> _loadMeals() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final meals = await _api.fetchMealsByCategory(widget.categoryName);
      if (!mounted) return;
      setState(() {
        _meals = meals;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = networkErrorMessage;
        _loading = false;
      });
    }
  }

  Widget _buildBody() {
    // Show the big spinner only on the first load. During pull-to-refresh
    // the list stays visible under the small refresh spinner.
    if (_loading && _meals.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return ErrorView(message: _error!, onRetry: _loadMeals);
    }
    if (_meals.isEmpty) {
      return const Center(child: Text('No meals in this category.'));
    }
    return RefreshIndicator(
      onRefresh: _loadMeals,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: 6),
        itemCount: _meals.length,
        itemBuilder: (context, index) {
          final meal = _meals[index];
          return MealCard(
            meal: meal,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MealDetailScreen(mealId: meal.id),
                ),
              );
            },
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.categoryName)),
      body: _buildBody(),
    );
  }
}
