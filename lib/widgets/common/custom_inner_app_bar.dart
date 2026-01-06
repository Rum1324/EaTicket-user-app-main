import 'package:eaticket_user_app/constants/color.dart';
import 'package:flutter/material.dart';

AppBar customInnerAppBar({required context, required title}) {
  return AppBar(
    iconTheme: IconThemeData(color: Theme.of(context).colorScheme.onBackground),
    title: Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: TextStyle(color: Theme.of(context).colorScheme.onBackground),
      ),
    ),
    backgroundColor: kSecondaryContainerColor,
  );
}
