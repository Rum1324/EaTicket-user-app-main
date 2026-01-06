import 'dart:developer';

import 'package:eaticket_user_app/model/location_selection.dart';
import 'package:eaticket_user_app/model/menu.dart';
import 'package:eaticket_user_app/service/http_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AvailableMenuNotifier extends StateNotifier<List<MenuMeal>?> {
  AvailableMenuNotifier() : super(null);

  final httpService = HTTPService();

  void updateAvailableMealList(BuildContext? context) async {
    // state = availableMeals;
    state = await httpService.fetchAvailableMenu(context);
  }

  List<MenuMeal> getfilteredAvailableMenu(
      List<MenuMeal>? mealList, LocationSelection location) {
    if (mealList == null) {
      return [];
    }

    List<MenuMeal> filteredList = [];

    for (var meal in mealList) {
      String displayTitle = meal.displayTitle;
      // Skip tickets based on location and display title
      if (location == LocationSelection.takeout) {
        if (!displayTitle.contains("テイクアウト")) {
          continue; // Skip if takeout location but not a takeout meal
        }
      } else if (location == LocationSelection.eatin) {
        if (displayTitle.contains("テイクアウト")) {
          continue; // Skip if eat-in location but is a takeout meal
        }
      }
      filteredList.add(meal);
    }
    return filteredList;
  }
}

final availableMealProvider =
    StateNotifierProvider<AvailableMenuNotifier, List<MenuMeal>?>((ref) {
  final notifier = AvailableMenuNotifier();
  notifier.updateAvailableMealList(null);
  return notifier;
});

class SelectedMealIndexNotifier extends StateNotifier<int?> {
  SelectedMealIndexNotifier() : super(null);

  void selectMeal(int index) {
    state = index;
  }
}

final selectedMealIndexProvider =
    StateNotifierProvider<SelectedMealIndexNotifier, int?>(
        (ref) => SelectedMealIndexNotifier());
