import 'package:categories_meal_app/model/meal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoritesProviders extends StateNotifier<List<Meal>> {
  FavoritesProviders()
      : super(
            []); //we pass empty list of data that we define in notifier that will change overtime.

  bool toggledMealFavoriteState(Meal meal) {
    final mealIsContain = state.contains(meal);
//state is a list of meals that we provided in StateNotifier.
    if (mealIsContain) {
      state = state.where((m) {
        return m.id != meal.id; // m.id is not equal to meal.id
      }).toList();
      return false;
    } else {
      state = [...state, meal];
      return true;
    }
  }
}

final favoriteMealProvider =
    StateNotifierProvider<FavoritesProviders, List<Meal>>((ref) {
  return FavoritesProviders();
});
