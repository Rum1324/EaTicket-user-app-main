import 'package:auto_size_text/auto_size_text.dart';
import 'package:eaticket_user_app/model/menu.dart';
import 'package:eaticket_user_app/provider/user_provider.dart';
import 'package:eaticket_user_app/router/router.dart';
import 'package:eaticket_user_app/constants/color.dart';
import 'package:eaticket_user_app/widgets/common/custom_app_bar.dart';
import 'package:eaticket_user_app/widgets/common/custom_inner_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'dart:developer';

class NewOrderPage extends ConsumerStatefulWidget {
  const NewOrderPage({super.key, required this.menuMeal});

  // final Meal meal;
  final MenuMeal menuMeal;

  @override
  ConsumerState<NewOrderPage> createState() => _NewOrderPageState();
}

class _NewOrderPageState extends ConsumerState<NewOrderPage> {
  MealSize selectedMealSize = MealSize.M;
  @override
  Widget build(BuildContext context) {
    log(widget.menuMeal.priceMap.toString());
    final user = ref.read(userProvider);
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: customInnerAppBar(context: context, title: '戻る'),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 0, bottom: 8),
              // padding: EdgeInsets.only(top: 20, bottom: 18),
              child: CustomAppBar(title: '購入の確認'),
            ),
            FittedBox(
              child: Container(
                decoration: BoxDecoration(
                    color: kPrimaryContainerColor,
                    borderRadius: BorderRadius.circular(11)),
                // width: 500,
                // height: 250,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 36, horizontal: 100),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${user!.displayName}',
                          style: const TextStyle(
                              fontSize: 24, color: kGreyFontColor),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '商品：${widget.menuMeal.displayTitle}',
                          style: const TextStyle(
                              fontSize: 24, color: kOnPrimaryContainerColor),
                        ),
                        const SizedBox(height: 30),
                        // const SizedBox(height: 20),
                        const Text(
                          'サイズをお選び下さい',
                          style: TextStyle(fontSize: 24),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            mealSizeSelectionButton(MealSize.M, "並盛"),
                            const SizedBox(width: 10),
                            mealSizeSelectionButton(MealSize.L, "大盛"),
                            const SizedBox(width: 10),
                            widget.menuMeal.priceMap.containsKey(MealSize.XL)
                                ? mealSizeSelectionButton(MealSize.XL, "特盛")
                                : const SizedBox.shrink(),
                          ],
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "＊具の量はそのままです",
                          style: TextStyle(color: kGreyFontColor),
                        ),
                        const SizedBox(height: 20),
                        Text(
                            '金額：¥${widget.menuMeal.priceMap[selectedMealSize]}',
                            style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.w900,
                                color: kPrimaryColor)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: () {
                context.push(Routes.nestedPaymentPage,
                    extra:
                        Meal.fromMenuMeal(widget.menuMeal, selectedMealSize));
              },
              child: Container(
                width: 145,
                height: 60,
                decoration: BoxDecoration(
                    color: kPrimaryContainerColor,
                    border: Border.all(color: kPrimaryColor, width: 3),
                    borderRadius: BorderRadius.circular(8)),
                child: const Center(
                    child: Text(
                  '購入確定',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: kPrimaryColor),
                )),
              ),
            ),
            // const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget mealSizeSelectionButton(MealSize mealSize, String label) {
    return GestureDetector(
      onTap: () => setState(() {
        selectedMealSize = mealSize;
      }),
      child: Container(
          width: 90,
          height: 50,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: kPrimaryColor,
                width: selectedMealSize == mealSize ? 3 : 0,
              )),
          child: Center(
            child: Text(
              label,
              style: const TextStyle(
                  fontSize: 20, color: kOnPrimaryContainerColor),
            ),
          )),
    );
  }
}
