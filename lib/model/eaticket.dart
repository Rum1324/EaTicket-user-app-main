import 'dart:developer';

import 'package:eaticket_user_app/model/menu.dart';

MealType? mealTypeFromString(String? string) {
  if (string == null) {
    return null;
  }
  for (var status in MealType.values) {
    if (status.name.toLowerCase() == string.toLowerCase()) {
      // Case-insensitive comparison
      return status;
    }
  }
  return null; // Or throw an exception if the string is not found
}

class Eaticket {
  const Eaticket({
    required this.mealType,
    required this.user,
    required this.ticketId,
    required this.ticketHash,
    required this.createdAt,
    required this.isUsed,
    required this.usedAt,
    // required this.title,
    required this.displayTitle,
    required this.size,
    required this.price,
    this.available = true,
  });

  final String ticketId;
  final String user;
  final MealType mealType;
  final String ticketHash;
  final String createdAt;
  final bool isUsed;
  final String? usedAt;
  final String displayTitle;
  final String size;
  final int price;
  final bool available;

  Eaticket copyWith({bool? available}) {
    return Eaticket(
      mealType: mealType,
      user: user,
      ticketId: ticketId,
      ticketHash: ticketHash,
      createdAt: createdAt,
      isUsed: isUsed,
      usedAt: usedAt,
      displayTitle: displayTitle,
      size: size,
      price: price,
      available: available ?? this.available,
    );
  }

  factory Eaticket.fromJson(Map<String, dynamic> json) {
    final mealType = mealTypeFromString(json['ticket_type']);
    return Eaticket(
        ticketId: json['ticket_id'],
        user: json['user'],
        mealType: mealType!,
        ticketHash: json['ticket_hash'],
        createdAt: json['created_at'],
        isUsed: json['is_used'],
        usedAt: json['used_at'],

        // title: json['title'],
        displayTitle: json['displayTitle'],
        size: json['size'],
        price: json['price']);
  }

  static List<Eaticket> fromList(List<dynamic> jsonList) {
    final list = <Eaticket>[];
    for (final elementJson in jsonList) {
      try {
        final obj = Eaticket.fromJson(elementJson as Map<String, dynamic>);
        list.add(obj);
      } catch (e) {
        log('error $e parsing $elementJson');
      }
    }
    return list;
  }
}

// const Map<MealType, Meal> mealsMap = {
//   MealType.TO_Curry: Meal(
//     mealType: MealType.TO_Curry,
//     title: 'カレー（テイクアウト）',
//     displayTitle: 'カレー\n（テイクアウト）',
//     priceMap: 350,
//   ),
//   MealType.Curry: Meal(
//     mealType: MealType.Curry,
//     title: 'カレー',
//     displayTitle: 'カレー',
//     priceMap: 370,
//   ),
//   MealType.TO_Torikara: Meal(
//     mealType: MealType.TO_Torikara,
//     title: 'とりから（テイクアウト）',
//     displayTitle: 'とりから\n（テイクアウト）',
//     priceMap: 400,
//   ),
//   MealType.Torikara: Meal(
//     mealType: MealType.Torikara,
//     title: 'とりから',
//     displayTitle: 'とりから',
//     priceMap: 420,
//   ),
//   MealType.TO_Lunch: Meal(
//     mealType: MealType.TO_Lunch,
//     title: 'バラエティランチ（テイクアウト）',
//     displayTitle: 'バラエティランチ\n（テイクアウト）',
//     priceMap: 450,
//   ),
//   MealType.Lunch: Meal(
//     mealType: MealType.Lunch,
//     title: 'バラエティランチ',
//     displayTitle: 'バラエティランチ',
//     priceMap: 470,
//   ),
//   MealType.TO_Don_Rice: Meal(
//     mealType: MealType.TO_Don_Rice,
//     title: '丼ライス（テイクアウト）',
//     displayTitle: '丼ライス\n（テイクアウト）',
//     priceMap: 350,
//   ),
//   MealType.Don_Rice: Meal(
//     mealType: MealType.Don_Rice,
//     title: '丼ライス',
//     displayTitle: '丼ライス',
//     priceMap: 420,
//   ),
//   MealType.Wa_men: Meal(
//     mealType: MealType.Wa_men,
//     title: '和麺',
//     displayTitle: '和麺',
//     priceMap: 320,
//   ),
//   MealType.Chinese_Men: Meal(
//     mealType: MealType.Chinese_Men,
//     title: '中華麺',
//     displayTitle: '中華麺',
//     priceMap: 370,
//   ),
// };
