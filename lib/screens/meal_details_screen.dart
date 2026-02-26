import 'package:categories_meal_app/model/meal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:categories_meal_app/providers/favorites_providers.dart';

class MealsDetailScreen extends ConsumerWidget {
  const MealsDetailScreen({
    super.key,
    required this.mealDetails,
    // required this.onToggledFavorites
  });

  final Meal mealDetails;
  // final void Function(Meal meal) onToggledFavorites;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoriteMeals = ref.watch(favoriteMealProvider);

    final isFavorite = favoriteMeals.contains(mealDetails);

    return Scaffold(
      appBar: AppBar(
        title: Text(mealDetails.title),
        actions: [
          IconButton(
              onPressed: () {
                // return onToggledFavorites(mealDetails);
                final wasAdded = ref
                    .read(favoriteMealProvider.notifier)
                    .toggledMealFavoriteState(mealDetails);
                ScaffoldMessenger.of(context).clearSnackBars();
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(wasAdded
                        ? 'Meal added as a favorite.'
                        : 'Meal removed.')));
              },
              icon: Icon(isFavorite ?Icons.star : Icons.star_border))
        ],
      ),
      body: ListView(
        children: [
          Image.network(
            mealDetails.imageUrl,
            height: 300,
            fit: BoxFit.cover,
            width: double.infinity,
          ),
          const SizedBox(height: 14),
          Text(
            'Ingredients',
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .titleLarge!
                .copyWith(color: Theme.of(context).colorScheme.onSurface),
          ),
          const SizedBox(height: 10),
          for (final ingreidents in mealDetails.ingredients)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Text(
                ingreidents,
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge!
                    .copyWith(color: Theme.of(context).colorScheme.onSurface),
              ),
            ),
          const SizedBox(height: 10),
          for (final steps in mealDetails.steps)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Text(steps,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      color: Theme.of(context).colorScheme.onSurface)),
            ),
        ],
      ),
    );
  }
}
