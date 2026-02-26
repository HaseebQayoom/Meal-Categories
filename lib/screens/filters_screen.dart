import 'package:flutter/material.dart';
import 'package:categories_meal_app/providers/filters_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// class FiltersScreen extends ConsumerStatefulWidget {
class FiltersScreen extends ConsumerWidget {
  const FiltersScreen({super.key
      // required this.selectedMeal
      });

  // final Map<Filters, bool> selectedMeal;

//   @override
//   ConsumerState<FiltersScreen> createState() {
//     return _FiltersScreenState();
//   }
// }

// class _FiltersScreenState extends ConsumerState<FiltersScreen> {
//   var _glutenFilterSet = false;
//   var _lactoseFilterSet = false;
//   var _vegetarinFilterSet = false;
//   var _veganFilterSet = false;

  // @override
  // void initState() {
  //   super.initState();

  //   final activeFilters = ref.read(FiltersProvider);

  //   _glutenFilterSet = activeFilters[Filters.glutenFree]!;
  //   _lactoseFilterSet = activeFilters[Filters.lactoseFree]!;
  //   _vegetarinFilterSet = activeFilters[Filters.vegetarin]!;
  //   _veganFilterSet = activeFilters[Filters.vegan]!;

  // _glutenFilterSet = widget.selectedMeal[Filters.glutenFree]!;
  // _lactoseFilterSet = widget.selectedMeal[Filters.lactoseFree]!;
  // _vegetarinFilterSet = widget.selectedMeal[Filters.vegetarin]!;
  // _veganFilterSet = widget.selectedMeal[Filters.vegan]!;
  // }

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final activeFilters = ref.watch(filtersProvider);
    
    return Scaffold(
        appBar: AppBar(
          title: const Text('Yours filtered meals'),
        ),
        body:
            // PopScope( //here we sent all selected filters to meal screen now we will send set filters in meal screen even if one filter is switched on.
            //     // canPop: false,
            //     canPop: true,
            //     onPopInvokedWithResult: (didPop, result) {
            //       // if (didPop) return;
            //       ref.read(FiltersProvider.notifier).setFillters({
            //         Filters.glutenFree: _glutenFilterSet,
            //         Filters.lactoseFree: _lactoseFilterSet,
            //         Filters.vegan: _veganFilterSet,
            //         Filters.vegetarin: _vegetarinFilterSet,
            //       });
            //       if (didPop) return;
            //       // Navigator.of(context).pop();
            //     },
            //     child:
            Column(
          children: [
            SwitchListTile(
              // value: _glutenFilterSet,
              value: activeFilters[Filters.glutenFree]!,
              onChanged: (newValue) {
                ref
                    .read(filtersProvider.notifier)
                    .setFilter(Filters.glutenFree, newValue);
                // setState(() {
                //   _glutenFilterSet = newValue;
                // });
              },
              title: Text(
                'Gluten_free',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge!
                    .copyWith(color: Theme.of(context).colorScheme.onSurface),
              ),
              subtitle: Text(
                'Only include gluten-free meals',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall!
                    .copyWith(color: Theme.of(context).colorScheme.onSurface),
              ),
              activeColor: Theme.of(context).colorScheme.tertiary,
              contentPadding: const EdgeInsets.only(left: 34, right: 22),
            ),
            SwitchListTile(
              // value: _lactoseFilterSet,
              value: activeFilters[Filters.lactoseFree]!,
              onChanged: (newValue) {
                ref
                    .read(filtersProvider.notifier)
                    .setFilter(Filters.lactoseFree, newValue);
                // setState(() {
                //   _lactoseFilterSet = newValue;
                // });
              },
              title: Text(
                'Lactose-free',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge!
                    .copyWith(color: Theme.of(context).colorScheme.onSurface),
              ),
              subtitle: Text(
                'Only include lactose-free meals',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall!
                    .copyWith(color: Theme.of(context).colorScheme.onSurface),
              ),
              activeColor: Theme.of(context).colorScheme.tertiary,
              contentPadding: const EdgeInsets.only(left: 34, right: 22),
            ),
            SwitchListTile(
              // value: _veganFilterSet,
              value: activeFilters[Filters.vegan]!,
              onChanged: (newValue) {
                ref
                    .watch(filtersProvider.notifier)
                    .setFilter(Filters.vegan, newValue);
                // setState(() {
                //   _veganFilterSet = newValue;
                // });
              },
              title: Text(
                'Vegan',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge!
                    .copyWith(color: Theme.of(context).colorScheme.onSurface),
              ),
              subtitle: Text(
                'Only include vegan meals',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall!
                    .copyWith(color: Theme.of(context).colorScheme.onSurface),
              ),
              activeColor: Theme.of(context).colorScheme.tertiary,
              contentPadding: const EdgeInsets.only(left: 34, right: 22),
            ),
            SwitchListTile(
              value: activeFilters[Filters.vegetarin]!,
              onChanged: (newValue) {
                ref
                    .read(filtersProvider.notifier)
                    .setFilter(Filters.vegetarin, newValue);
                // setState(() {
                //   _vegetarinFilterSet = newValue;
                // });
              },
              title: Text(
                'Vegetarin',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge!
                    .copyWith(color: Theme.of(context).colorScheme.onSurface),
              ),
              subtitle: Text(
                'Only include vegetarin meals',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall!
                    .copyWith(color: Theme.of(context).colorScheme.onSurface),
              ),
              activeColor: Theme.of(context).colorScheme.tertiary,
              contentPadding: const EdgeInsets.only(left: 34, right: 22),
            ),
          ],
        ));
    // );
  }
}
