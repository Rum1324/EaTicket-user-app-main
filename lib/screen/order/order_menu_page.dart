import 'dart:developer';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:eaticket_user_app/model/menu.dart';
import 'package:eaticket_user_app/provider/location_selection_provider.dart';
import 'package:eaticket_user_app/provider/meal_provider.dart';
import 'package:eaticket_user_app/provider/payment_status_provider.dart';
import 'package:eaticket_user_app/provider/user_provider.dart';
import 'package:eaticket_user_app/router/router.dart';
import 'package:eaticket_user_app/constants/color.dart';
import 'package:eaticket_user_app/widgets/common/custom_app_bar.dart';
import 'package:eaticket_user_app/widgets/common/custom_scrollable_center_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class OrderPage extends ConsumerStatefulWidget {
  const OrderPage({super.key});

  @override
  ConsumerState<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends ConsumerState<OrderPage> {
  final ScrollController _scrollController = ScrollController();
  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
  // @override
  // void initState() {
  //   super.initState();
  //   final paymentInfo = ref.read(paymentInfoProvider);
  //   if (paymentInfo?.paymentStatus == true) {
  //     log('Called');
  //     context.go(Routes.menuPage);
  //     ref.read(paymentInfoProvider.notifier).setPaymentStatus(false);
  //   }
  // }

  @override
  void initState() {
    super.initState();
    ref.read(availableMealProvider.notifier).updateAvailableMealList(context);
  }

  @override
  Widget build(BuildContext context) {
    final location = ref.watch(locationSelectionProvider);
    final mealList = ref.watch(availableMealProvider);
    final filteredMealList = ref
        .read(availableMealProvider.notifier)
        .getfilteredAvailableMenu(mealList, location!);
    final Widget child;
    if (filteredMealList.isEmpty) {
      child = const ScrollableCenterCustomText(
          title: "メニューが更新されていません。(Data empty)");
    } else {
      child = availableMealListView(filteredMealList, context);
    }

    return RefreshIndicator(
      onRefresh: () async {
        ref
            .read(availableMealProvider.notifier)
            .updateAvailableMealList(context);
      },
      child: Column(children: [
        const Padding(
          padding: EdgeInsets.only(top: 30, bottom: 18.0, left: 30, right: 30),
          child: CustomAppBar(
            title: '食券を選択',
            showSwitchLocationButton: true,
          ),
        ),
        Expanded(child: child)
      ]),
    );
  }

  Widget availableMealListView(List<MenuMeal> mealList, BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 50),
        child: Scrollbar(
          controller: _scrollController,
          thumbVisibility: true,
          thickness: 8,
          radius: const Radius.circular(8),
          child: ListView.builder(
            controller: _scrollController,
            itemCount: mealList.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: MediaQuery.of(context).size.width * 0.12,
                    vertical: 6),
                child: Container(
                  decoration: BoxDecoration(
                      color: kPrimaryContainerColor,
                      borderRadius: BorderRadius.circular(10)),
                  child: Flex(
                    direction: Axis.horizontal,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Container(
                        height: 90,
                        width: MediaQuery.of(context).size.width * 0.335,
                        padding: const EdgeInsets.only(left: 15),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: AutoSizeText(
                            mealList[index].displayTitle,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 57,
                        child: VerticalDivider(
                          color: kPrimaryColor,
                          // width: 5,
                          thickness: 1,
                        ),
                      ),
                      Text(
                        '¥${mealList[index].priceMap[MealSize.M].toString()}~',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      GestureDetector(
                        onTap: () {
                          context.push(Routes.nestedNewOrderPage,
                              extra: mealList[index]);
                        },
                        child: Container(
                          width: 85,
                          height: 50,
                          decoration: BoxDecoration(
                              border:
                                  Border.all(color: kPrimaryColor, width: 3),
                              borderRadius: BorderRadius.circular(8)),
                          child: const Center(
                              child: Text(
                            '購入',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: kPrimaryColor),
                          )),
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
          ),
        ));
  }
}
