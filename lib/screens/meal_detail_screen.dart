import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';
import '../widgets/error_view.dart';
import '../widgets/net_image.dart';

/// Full recipe for one meal, with a heart button to save it as a favorite.
///
/// If [mealId] is null, the screen loads a random meal instead
/// (used by the Random Meal button on the Home screen).
class MealDetailScreen extends StatefulWidget {
  final String? mealId;

  const MealDetailScreen({super.key, this.mealId});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealApi _api = MealApi();
  final FavoritesStorage _storage = FavoritesStorage();

  Meal? _meal;
  bool _isFavorite = false;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadMeal();
  }

  Future<void> _loadMeal() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final Meal? meal = widget.mealId == null
          ? await _api.fetchRandomMeal()
          : await _api.fetchMealById(widget.mealId!);
      if (meal == null) {
        throw Exception('Meal not found');
      }
      final isFavorite = await _storage.isFavorite(meal.id);
      if (!mounted) return;
      setState(() {
        _meal = meal;
        _isFavorite = isFavorite;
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

  Future<void> _toggleFavorite() async {
    final meal = _meal;
    if (meal == null) return;
    final nowFavorite = await _storage.toggleFavorite(meal);
    if (!mounted) return;
    setState(() {
      _isFavorite = nowFavorite;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(nowFavorite
            ? 'Added to favorites'
            : 'Removed from favorites'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return ErrorView(message: _error!, onRetry: _loadMeal);
    }
    final meal = _meal!;
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      children: [
        NetImage(url: meal.imageUrl, height: 260, width: double.infinity),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(meal.name, style: textTheme.headlineSmall),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  Chip(
                    avatar: const Icon(Icons.category, size: 18),
                    label: Text(meal.category ?? 'Unknown category'),
                  ),
                  Chip(
                    avatar: const Icon(Icons.public, size: 18),
                    label: Text(meal.area ?? 'Unknown area'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text('Ingredients', style: textTheme.titleLarge),
              const SizedBox(height: 8),
              for (final ingredient in meal.ingredients)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text('•  $ingredient'),
                ),
              const SizedBox(height: 16),
              Text('Instructions', style: textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(meal.instructions ?? 'No instructions available.'),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_meal?.name ?? 'Recipe'),
        actions: [
          IconButton(
            // The heart is only active once the meal has loaded.
            onPressed: _meal == null ? null : _toggleFavorite,
            icon: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border),
            color: _isFavorite ? Colors.red : null,
            tooltip: _isFavorite ? 'Remove from favorites' : 'Add to favorites',
          ),
        ],
      ),
      body: _buildBody(),
    );
  }
}
