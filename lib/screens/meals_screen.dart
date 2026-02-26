import 'package:categories_meal_app/model/meal.dart';
import 'package:categories_meal_app/screens/meal_details_screen.dart';
import 'package:categories_meal_app/widgets/meals_item.dart';
import 'package:flutter/material.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen(
      {super.key,
      required this.meals,
      this.title,
      // required this.onToggledFavorites
      });

  // final Category category;//we can take selected category in this screen and then filter it.
  final List<Meal> meals;
  final String? title;
  // final void Function(Meal meal) onToggledFavorites;

  void selectedMeal(BuildContext context, Meal meal) {
    Navigator.of(context).push(MaterialPageRoute(builder: (ctx) {
      return MealsDetailScreen(
          mealDetails: meal, 
          // onToggledFavorites: onToggledFavorites
          );
    }));
  }

  @override
  Widget build(BuildContext context) {
    Widget content = Center(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Uh oh... nothing here',
              style: Theme.of(context)
                  .textTheme
                  .headlineLarge!
                  .copyWith(color: Theme.of(context).colorScheme.onSurface),
            ),
            const SizedBox(height: 16),
            Text(
              'try to select different category!',
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
          ],
        ),
      ),
    );

    if (meals.isNotEmpty) {
      content = ListView.builder(
          itemCount: meals.length,
          itemBuilder: (ctx, index) => MealsItem(
              meal: meals[index],
              selectedMeal: (context, meals) => selectedMeal(context, meals)));
    }

    if (title == null) {
      return content;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(title!),
      ),
      body: content,
    );
  }
}
