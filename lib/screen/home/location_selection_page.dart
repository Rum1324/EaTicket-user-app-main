import 'dart:developer';

import 'package:eaticket_user_app/constants/color.dart';
import 'package:eaticket_user_app/model/location_selection.dart';
import 'package:eaticket_user_app/provider/location_selection_provider.dart';
import 'package:eaticket_user_app/router/router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LocationSelectionPage extends ConsumerWidget {
  const LocationSelectionPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "   利用方法を選択：",
            style: TextStyle(fontSize: 41),
          ),
          const SizedBox(height: 55),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomOutlinedButton(ref, "イートインで利用", LocationSelection.eatin),
              const SizedBox(width: 45),
              CustomOutlinedButton(ref, "テイクアウトで利用", LocationSelection.takeout)
            ],
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

class CustomOutlinedButton extends StatelessWidget {
  const CustomOutlinedButton(this.ref, this.text, this.location, {super.key});
  final WidgetRef ref;
  final String text;
  final LocationSelection location;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        log("tapped!");
        ref
            .read(locationSelectionProvider.notifier)
            .setLocationSelection(location);
        context.go(Routes.orderPage);
      },
      child: Container(
        width: 320,
        height: 85,
        decoration: BoxDecoration(
            border: Border.all(color: kPrimaryColor, width: 3),
            borderRadius: BorderRadius.circular(8)),
        child: Center(
            child: Text(
          text,
          style: const TextStyle(
              fontWeight: FontWeight.bold, fontSize: 30, color: kPrimaryColor),
        )),
      ),
    );
  }
}
