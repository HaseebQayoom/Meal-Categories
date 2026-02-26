import 'package:categories_meal_app/providers/meals_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum Filters {
  glutenFree,
  lactoseFree,
  vegetarin,
  vegan,
}

class FiltersNotifier extends StateNotifier<Map<Filters, bool>> {
  FiltersNotifier()
      : super({
          //this map will be change and set by setFilters and setFilter function and this map will be return when we call it in tabScreen
          Filters.glutenFree: false,
          Filters.lactoseFree: false,
          Filters.vegan: false,
          Filters.vegetarin: false,
        });

  void setFillters(Map<Filters, bool> chosenFilters) {
    state = chosenFilters;
  }

  void setFilter(Filters filters, bool isActive) {
    //state[filters] = isActive; //not allowed! => mutating the state.

    state = {
      ...state, //the old filter and value will be overwrite by the new filter and value.
      filters: isActive,
    };
  }
}

final filtersProvider =
    StateNotifierProvider<FiltersNotifier, Map<Filters, bool>>(
        (ref) => FiltersNotifier());

final filteredMealsprovider = Provider((ref) {
  final meals = ref.watch(mealsProvider);
  final activeFilters = ref.watch(filtersProvider);

  return meals.where((meal) {
    if (activeFilters[Filters.glutenFree]! && !meal.isGlutenFree) {
      return false;
    } else if (activeFilters[Filters.lactoseFree]! && !meal.isLactoseFree) {
      return false;
    } else if (activeFilters[Filters.vegan]! && !meal.isVegan) {
      return false;
    } else if (activeFilters[Filters.vegetarin]! && !meal.isVegetarian) {
      return false;
    }
    return true;
  }).toList();
});
