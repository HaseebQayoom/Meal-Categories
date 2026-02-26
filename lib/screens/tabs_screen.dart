import 'package:categories_meal_app/screens/categories_screen.dart';
import 'package:categories_meal_app/screens/filters_screen.dart';
import 'package:categories_meal_app/screens/meals_screen.dart';
import 'package:categories_meal_app/widgets/main_drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:categories_meal_app/providers/favorites_providers.dart';
import 'package:categories_meal_app/providers/filters_provider.dart';

const kIntialFilters = {
  Filters.glutenFree: false,
  Filters.lactoseFree: false,
  Filters.vegan: false,
  Filters.vegetarin: false,
};

class TabsScreen extends ConsumerStatefulWidget {
  const TabsScreen({super.key});

  @override
  ConsumerState<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends ConsumerState<TabsScreen> {
  int _selectPageIndex = 0;

  // final List<Meal> favoriteMeals = [];
  // Map<Filters, bool> selectedFilters = kIntialFilters;

  // void _toggedFavoritesStatus(Meal meal) {
  //   final isExisting = favoriteMeals.contains(meal);

  //   if (isExisting) {
  //     setState(() {
  //       favoriteMeals.remove(meal);
  //     });
  //     showMessage('Meal is no longer favorites');
  //   } else {
  //     setState(() {
  //       favoriteMeals.add(meal);
  //     });
  //     showMessage('marked as favorites');
  //   }
  // }

  void selectedPage(int index) {
    setState(() {
      _selectPageIndex = index;
    });
  }

  void selectPageOnDrawer(String identifier) async {
    Navigator.of(context).pop();

    if (identifier == 'Filters') {
      // final result = await Navigator.of(context)
      Navigator.of(context).push<Map<Filters, bool>>(MaterialPageRoute(
          builder: (ctx) => const FiltersScreen(
              // selectedMeal: selectedFilters,
              )));

      // setState(() {
      //   selectedFilters = result ?? kIntialFilters;
      // });
    }
  }

  @override
  Widget build(BuildContext context) { 
    final availableMeals = ref.watch(filteredMealsprovider);

    // final meals = ref.watch((mealsProvider));

    // final activeFilters = ref.watch(filtersProvider);
    // final availableMeals = dummyMeals.where((meal) {
    

   
    //meals.where((meal) {
    //    if (activeFilters[Filters.glutenFree]! && !meal.isGlutenFree) {
    //     return false;
    //   } else if (activeFilters[Filters.lactoseFree]! && !meal.isLactoseFree) {
    //     return false;
    //   } else if (activeFilters[Filters.vegan]! && !meal.isVegan) {
    //     return false;
    //   } else if (activeFilters[Filters.vegetarin]! && !meal.isVegetarian) {
    //     return false;
    //   }
    //   return true;

    // if (selectedFilters[Filters.glutenFree]! && !meal.isGlutenFree) {
    //   return false;
    // } else if (selectedFilters[Filters.lactoseFree]! && !meal.isLactoseFree) {
    //   return false;
    // } else if (selectedFilters[Filters.vegan]! && !meal.isVegan) {
    //   return false;
    // } else if (selectedFilters[Filters.vegetarin]! && !meal.isVegetarian) {
    //   return false;
    // }
    // return true;

    //

    Widget activePage = CategoriesScreen(
      // OnToggledFavorites: _toggedFavoritesStatus,
      mealsFiltered: availableMeals,
    );

    var activePageTitle = 'Categories';

    if (_selectPageIndex == 1) {
      final favoriteMeals = ref.watch(favoriteMealProvider);
      setState(() {
        activePage = MealsScreen(
          meals: favoriteMeals,
          // onToggledFavorites: _toggedFavoritesStatus
        );
        activePageTitle = 'Favorites';
      });
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(activePageTitle),
      ),
      drawer: MainDrawer(onSelectedScreen: selectPageOnDrawer),
      body: activePage,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectPageIndex,
        onTap: selectedPage,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.set_meal), label: 'Categories'),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'favroites')
        ],
      ),
    );
  }
}
