import 'package:categories_meal_app/data/dummy_data.dart';
import 'package:categories_meal_app/model/category.dart';
import 'package:categories_meal_app/model/meal.dart';
import 'package:categories_meal_app/screens/meals_screen.dart';
import 'package:categories_meal_app/widgets/category_grid_veiw_item.dart';
import 'package:flutter/material.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen(
      {super.key,
      // required this.OnToggledFavorites,
      required this.mealsFiltered});

  // final void Function(Meal meal) OnToggledFavorites;
  final List<Meal> mealsFiltered;

  void selectedCategory(BuildContext context, Category category) {
    // final filteredMeals = dummyMeals.where((meal) {
    final filteredMeals = mealsFiltered.where((meal){
      return meal.categories.contains(category.id);
    }).toList();
    Navigator.of(context).push(MaterialPageRoute(
        builder: (ctx) => MealsScreen(
              meals: filteredMeals,
              title: category.title,
              // onToggledFavorites: OnToggledFavorites,
            )));
  }

  @override
  Widget build(BuildContext context) {
    return GridView(
      padding: const EdgeInsets.all(24),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 3 / 2,
          mainAxisSpacing: 20,
          crossAxisSpacing: 20),
      children: [
        for (final category in availableCategories)
          CategoryGridVeiwItem(
            category: category,
            selectCategory: () {
              selectedCategory(context, category);
            },
          )
      ],
    );
  }
}
