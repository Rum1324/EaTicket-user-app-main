import 'package:flutter/material.dart';

class ScrollableCenterCustomText extends StatelessWidget {
  const ScrollableCenterCustomText({
    super.key,
    required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(slivers: <Widget>[
      SliverFillRemaining(
          child: Center(
              child: Text(
        title,
        style: const TextStyle(fontSize: 20),
      )))
    ]);
  }
}
