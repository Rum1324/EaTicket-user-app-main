import 'package:flutter/material.dart';

class Destination {
  const Destination({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

const destinations = [
  Destination(label: 'オーダー', icon: Icons.shopping_cart_outlined),
  Destination(label: 'My 食券', icon: Icons.set_meal)
];
  