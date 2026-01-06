import 'dart:developer';

import 'package:eaticket_user_app/model/location_selection.dart';
import 'package:flutter/material.dart';

enum MealType {
  TO_curry,
  curry,
  TO_torikara,
  torikara,
  TO_lunch,
  lunch,
  TO_don_rice,
  don_rice,
  wa_men,
  chinese_men,
  InvalidStringParse,
}

enum MealSize {
  M,
  L,
  XL,
}

class Meal {
  const Meal(
      {required this.mealType,
      // required this.title,
      required this.displayTitle,
      required this.price,
      required this.size
      // required this.priceMap,
      });

  final MealType mealType;
  // final String title;f
  final String displayTitle;
  final int price;
  final MealSize size;
  // final Map<MealSize, int> priceMap;

  factory Meal.fromMenuMeal(MenuMeal menuMeal, MealSize mealSize) {
    return Meal(
        mealType: menuMeal.mealType,
        displayTitle: menuMeal.displayTitle,
        price: menuMeal.priceMap[mealSize]!,
        size: mealSize);
  }

  // factory Meal.fromJson(Map<String, dynamic> json) {
  //   // final mealSize = MealSize.values.byName(json['size']);
  //   final Map<MealSize, int> priceMap = Map<MealSize, int>.from(json['price']
  //       .map((key, value) =>
  //           MapEntry(MealSize.values.byName(key.toString()), value as int)));
  //   return Meal(
  //     mealType: MealType.values.byName(json['ticket_type']),
  //     displayTitle: json['display_title'],
  //     priceMap: priceMap,
  //   );
  // }

  // factory Meal.fromJson(Map<String, dynamic> json) {
  //   return Meal(
  //       mealType: MealType.values.byName(json["ticket_type"]),
  //       displayTitle: json["display_title"],
  //       price: json["price"],
  //       size: json["size"]);
  // }
}

class MenuMeal {
  const MenuMeal(
      {required this.mealType,
      required this.displayTitle,
      required this.priceMap});
  final MealType mealType;
  final String displayTitle;
  final Map<MealSize, int> priceMap;

  static List<MenuMeal> menuMealListFromJson(List<Map<String, dynamic>> json) {
    // Parse the raw data
    // final List<dynamic> parsedData = json.decode(rawData);
    // final List<TicketItem> tickets = parsedData
    //     .map((item) => TicketItem.fromJson(item as Map<String, dynamic>))
    //     .toList();

    // Group tickets by ticket_type
    final Map<String, dynamic> groupedTickets = {};
    for (var ticket in json) {
      if (!groupedTickets.containsKey(ticket["ticket_type"])) {
        groupedTickets[ticket["ticket_type"]] = [];
      }
      groupedTickets[ticket["ticket_type"]]!.add(ticket);
    }

    // Create the refactored ticket types
    final refactoredTickets = groupedTickets.entries.map((entry) {
      // Create a price map for each size
      final Map<String, int> priceMap = {};
      for (var ticket in entry.value) {
        priceMap[ticket.size] = ticket.price;
      }

      // All tickets in the same group should have the same display title,
      // so we just take the first one
      final displayTitle = entry.value.first.displayTitle;
      final Map<MealSize, int> priceMapObject = Map<MealSize, int>.from(priceMap
          .map((key, value) => MapEntry(MealSize.values.byName(key), value)));

      return MenuMeal(
        mealType: MealType.values.byName(entry.key),
        displayTitle: displayTitle,
        priceMap: priceMapObject,
      );
    }).toList();

    // Sort the refactored tickets by ticket type for better display
    // refactoredTickets.sort((a, b) => a.ticketType.compareTo(b.ticketType));

    // setState(() {});
    return refactoredTickets;
  }

  static List<MenuMeal> createMenuMeals(
      List<dynamic> ticketsList) {
    // Create a map to group tickets by ticket_type
    Map<String, Map<String, dynamic>> groupedTickets = {};

    // Group tickets by ticket_type
    for (var ticket in ticketsList) {
      String ticketType = ticket['ticket_type'];
      String size = ticket['size'];
      int price = ticket['price'];
      String displayTitle = ticket['display_title'];

      // If this ticket_type hasn't been seen yet, initialize its entry
      if (!groupedTickets.containsKey(ticketType)) {
        groupedTickets[ticketType] = {
          'display_title': displayTitle,
          'prices': <String, int>{},
        };
      }

      // Add the size:price mapping to this ticket type's price map
      (groupedTickets[ticketType]!['prices'] as Map<String, int>)[size] = price;
    }

    // Convert the grouped map to List<MenuMeal>
    List<MenuMeal> menuMeals = [];

    groupedTickets.forEach((ticketType, data) {
      // Convert string ticket type to MealType enum
      MealType mealType = MealType.values.byName(ticketType);

      // Convert string sizes to MealSize enum in the price map
      Map<MealSize, int> priceMap = {};
      (data['prices'] as Map<String, int>).forEach((sizeStr, price) {
        MealSize mealSize = MealSize.values.byName(sizeStr);
        priceMap[mealSize] = price;
      });

      // Create MenuMeal object and add to list
      menuMeals.add(MenuMeal(
          mealType: mealType,
          displayTitle: data['display_title'],
          priceMap: priceMap));
    });

    return menuMeals;
  }
}

// class AvailableMeal {
//   const AvailableMeal(
//       {required this.mealType,
//       required this.displayTitle,
//       required this.priceMap});
//   final MealType mealType;
//   final String displayTitle;
//   final Map<MealSize, int> priceMap;

//   List<AvailableMeal> availableMealsFromList(List<Meal> mealList) {
//     final List<AvailableMeal> availableMealList = [];

//     for (var meal in mealList) {
//       if (!availableMealList.any((item) => item.mealType == meal.mealType)) {
//         availableMealList.add(AvailableMeal(
//           mealType: meal.mealType,
//           displayTitle: meal.displayTitle,
//           priceMap: {meal.size: meal.price},
//         ));
//       } else {
//         availableMealList
//             .firstWhere((item) => item.mealType == meal.mealType)
//             .priceMap[meal.size] = meal.price;
//       }
//     }
//     return availableMealList;
//   }
// }

  // MealType getMealType(String mealType) {
  //   if (mealType.toLowerCase() == 'TO_curry') {
  //     return MealType.TO_Curry;
  //   } else if (mealType.toLowerCase() == 'curry') {
  //     return MealType.Curry;
  //   } else if (mealType.toLowerCase() == 'TO_torikara') {
  //     return MealType.TO_Torikara;
  //   } else if (mealType.toLowerCase() == 'torikara') {
  //     return MealType.Torikara;
  //   } else if (mealType.toLowerCase() == 'TO_lunch') {
  //     return MealType.TO_Lunch;
  //   } else if (mealType.toLowerCase() == 'lunch') {
  //     return MealType.Lunch;
  //   } else if (mealType.toLowerCase() == 'TO_don_rice') {
  //     return MealType.TO_Don_Rice;
  //   } else if (mealType.toLowerCase() == 'don_rice') {
  //     return MealType.Don_Rice;
  //   } else if (mealType.toLowerCase() == 'wa_men') {
  //     return MealType.Wa_men;
  //   } else if (mealType.toLowerCase() == 'chinese_men') {
  //     return MealType.Chinese_Men;
  //   } else {
  //     throw ArgumentError('Invalid meal type: $mealType');
  //   }
  // }

  // String get mealTypeString {
  //   switch (mealType) {
  //     case MealType.TO_Curry:
  //       return 'TO_curry';
  //     case MealType.Curry:
  //       return 'curry';
  //     case MealType.TO_Torikara:
  //       return 'TO_torikara';
  //     case MealType.Torikara:
  //       return 'torikara';
  //     case MealType.TO_Lunch:
  //       return 'TO_lunch';
  //     case MealType.Lunch:
  //       return 'lunch';
  //     case MealType.TO_Don_Rice:
  //       return 'TO_don_rice';
  //     case MealType.Don_Rice:
  //       return 'don_rice';
  //     case MealType.Wa_men:
  //       return 'wa_men';
  //     case MealType.Chinese_Men:
  //       return 'chinese_men';
  //     case MealType.InvalidStringParse:
  //       return "InvalidStringParse";
  //   }
  // }
