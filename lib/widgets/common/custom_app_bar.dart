import 'package:eaticket_user_app/constants/color.dart';
import 'package:eaticket_user_app/model/location_selection.dart';
import 'package:eaticket_user_app/provider/location_selection_provider.dart';
import 'package:eaticket_user_app/provider/meal_provider.dart';
import 'package:eaticket_user_app/router/router.dart';
import 'package:eaticket_user_app/service/auth_service/auth_service_mobile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CustomAppBar extends ConsumerWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    this.showLogoutButton = false,
    this.showSwitchLocationButton = false,
  });

  final String title;
  final bool showLogoutButton;
  final bool showSwitchLocationButton;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Widget? customTrailingActionButton;
    double customTrailingActionButtonOffset = 10;

    if (showLogoutButton) {
      customTrailingActionButtonOffset = 160;
      customTrailingActionButton = SizedBox(
        height: 65,
        width: 160,
        child: ElevatedButton(
            onPressed: () {
              ref
                  .read(locationSelectionProvider.notifier)
                  .setLocationSelection(null);
              context.go(Routes.orderPage);
              AuthServiceApp().signOutWithGoogle(context: context);
            },
            child: const Text('ログアウト')),
      );
    } else if (showSwitchLocationButton) {
      final currentLocationSelection = ref.watch(locationSelectionProvider);
      customTrailingActionButtonOffset = 200.4;
      customTrailingActionButton = SizedBox(
        height: 54,
        width: 200.4,
        child: ElevatedButton(
            onPressed: () {
              ref
                  .read(locationSelectionProvider.notifier)
                  .toggleLocationSelection();
            },
            child: Text(
              currentLocationSelection == LocationSelection.eatin
                  ? "テイクアウトを表示"
                  : "イートインを表示",
              style: const TextStyle(fontSize: 18),
            )),
      );
    }

    return Center(
      child: SizedBox(
        height: 75,
        child:
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          SizedBox(width: customTrailingActionButtonOffset),
          // const SizedBox(width: 150),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SelectableText(
                title,
                style: Theme.of(context).textTheme.headlineLarge!.copyWith(),
              ),
              const SizedBox(
                width: 230,
                child: Divider(
                  thickness: 1.7,
                  height: 27,
                  color: kOnPrimaryContainerColor,
                ),
              )
            ],
          ),
          customTrailingActionButton ??
              SizedBox(
                width: customTrailingActionButtonOffset,
              )
        ]),
      ),
    );
  }
}
