import 'dart:math';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:eaticket_user_app/model/eaticket.dart';
import 'package:eaticket_user_app/model/eaticket_user.dart';
import 'package:eaticket_user_app/provider/eaticket_provider.dart';

import 'package:eaticket_user_app/provider/user_provider.dart';
import 'package:eaticket_user_app/router/router.dart';

import 'package:eaticket_user_app/constants/color.dart';
import 'package:eaticket_user_app/widgets/common/custom_app_bar.dart';
import 'package:eaticket_user_app/widgets/common/custom_scrollable_center_text.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class MyEaticketScreen extends ConsumerWidget {
  const MyEaticketScreen({super.key});

  final String username = "";
  // final List<Eaticket>? userEatickets = [];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final EaticketUser user = ref.watch(userProvider)!;
    final List<Eaticket>? userEatickets = ref.watch(userEaticketProvider);
    final Widget child;
    if (userEatickets == null) {
      child = CustomScrollView(slivers: <Widget>[
        SliverFillRemaining(
            child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '食券の読み込み時にエラーが起こりました。(Data null)',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
                onPressed: () async {
                  ref
                      .read(userEaticketProvider.notifier)
                      .updateUserEaticket(context, ref.read(userProvider)!);
                },
                child: const Text(
                  '更新',
                  style: TextStyle(fontSize: 20),
                )),
            const SizedBox(height: 150)
          ],
        ))
      ]);
    } else if (userEatickets.isEmpty) {
      child =
          const ScrollableCenterCustomText(title: '購入された食券はありません。(Data empty)');
    } else {
      child = UserEaticketListView(ref: ref, eaticketList: userEatickets);
    }
    return RefreshIndicator(
        onRefresh: () async {
          ref
              .read(userEaticketProvider.notifier)
              .updateUserEaticket(context, ref.read(userProvider)!);
        },
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                  top: 30, bottom: 8, right: 30, left: 30),
              child: CustomAppBar(
                title: '食券を利用: ${user.displayName}',
                showLogoutButton: true,
              ),
            ),
            Expanded(child: child),
          ],
        ));
  }
}

class UserEaticketListView extends StatelessWidget {
  UserEaticketListView({
    super.key,
    // required this.context,
    required this.ref,
    required this.eaticketList,
  });

  // final BuildContext context;
  final WidgetRef ref;
  final List<Eaticket> eaticketList;
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      controller: _scrollController,
      thickness: 8,
      radius: const Radius.circular(8),
      child: ListView.builder(
        controller: _scrollController,
        itemCount: eaticketList.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.symmetric(
                horizontal: max(MediaQuery.of(context).size.width * 0.21, 200),
                vertical: 15),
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
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AutoSizeText(
                            eaticketList[index].displayTitle,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          if (!eaticketList[index].available)
                            const Text(
                              '問題が報告され、現在利用できません',
                              style: TextStyle(
                                color: Colors.red,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                        ],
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
                  // Text(
                  //   '¥${mealList[index].price.toString()}',
                  //   style: Theme.of(context).textTheme.headlineMedium,
                  // ),
                  GestureDetector(
                    onTap: () {
                      context.push(Routes.nestedEaticketDetailPage,
                          extra: eaticketList[index]);
                    },
                    child: Container(
                      width: 85,
                      height: 50,
                      decoration: BoxDecoration(
                          border: Border.all(color: kPrimaryColor, width: 3),
                          borderRadius: BorderRadius.circular(8)),
                      child: const Center(
                          child: Text(
                        '表示',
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
    );
  }
}

// Widget aaa() {
//   return Expanded(
//       child: Padding(
//     padding: const EdgeInsets.symmetric(horizontal: 50),
//     child: Scrollbar(
//       controller: _scrollController,
//       thumbVisibility: true,
//       thickness: 8,
//       radius: const Radius.circular(8),
//       child: ListView.builder(
//         controller: _scrollController,
//         itemCount: mealList.length,
//         itemBuilder: (context, index) {
//           return Padding(
//             padding: EdgeInsets.symmetric(
//                 horizontal: Max(MediaQuery.of(context).size.width * 0.21, 200),
//                 vertical: 6),
//             child: Container(
//               decoration: BoxDecoration(
//                   color: kPrimaryContainerColor,
//                   borderRadius: BorderRadius.circular(10)),
//               child: Flex(
//                 direction: Axis.horizontal,
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   Container(
//                     height: 90,
//                     width: MediaQuery.of(context).size.width * 0.335,
//                     padding: const EdgeInsets.only(left: 15),
//                     child: Align(
//                       alignment: Alignment.centerLeft,
//                       child: AutoSizeText(
//                         mealList[index].displayTitle,
//                         textAlign: TextAlign.center,
//                         maxLines: 2,
//                         style: Theme.of(context).textTheme.headlineMedium,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 57,
//                     child: VerticalDivider(
//                       color: kPrimaryColor,
//                       // width: 5,
//                       thickness: 1,
//                     ),
//                   ),
//                   Text(
//                     '¥${mealList[index].price.toString()}',
//                     style: Theme.of(context).textTheme.headlineMedium,
//                   ),
//                   GestureDetector(
//                     onTap: () {
//                       context.push(Routes.nestedNewOrderPage,
//                           extra: mealList[index]);
//                     },
//                     child: Container(
//                       width: 85,
//                       height: 50,
//                       decoration: BoxDecoration(
//                           border: Border.all(color: kPrimaryColor, width: 3),
//                           borderRadius: BorderRadius.circular(8)),
//                       child: const Center(
//                           child: Text(
//                         '購入',
//                         style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 20,
//                             color: kPrimaryColor),
//                       )),
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     ),
//   ));
// }
