import 'package:flutter/material.dart';

import '../models/meal.dart';
import 'net_image.dart';

/// One row in a meal list: thumbnail + name.
/// Used on the meal list, search and favorites screens.
class MealCard extends StatelessWidget {
  final Meal meal;
  final VoidCallback onTap;

  const MealCard({super.key, required this.meal, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            NetImage(url: meal.imageUrl, width: 90, height: 90),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                meal.name,
                style: Theme.of(context).textTheme.titleMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Icon(Icons.chevron_right),
            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}
