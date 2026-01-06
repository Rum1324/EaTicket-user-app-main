// import 'package:eaticket_user_app/model/destination.dart';
// import 'package:eaticket_user_app/themes/color.dart';
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';

// class LayoutScaffold extends StatelessWidget {
//   const LayoutScaffold({
//     required this.navigationShell,
//     Key? key,
//   }) : super(key: key ?? const ValueKey<String>('LayoutScaffold'));

//   final StatefulNavigationShell navigationShell;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: navigationShell,
//       bottomNavigationBar: BottomNavigationBar(
//         iconSize: 40,
//         selectedLabelStyle:
//             const TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
//         unselectedFontSize: 19,
//         onTap: navigationShell.goBranch,
//         currentIndex: navigationShell.currentIndex,
//         items: const [
//           BottomNavigationBarItem(
//               icon: Icon(Icons.shopping_cart_outlined), label: "オーダー"),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: "My 食券"),
//         ],
//       ),
//     );
//   }
// }

// NavigationBar(
//         selectedIndex: navigationShell.currentIndex,
//         onDestinationSelected: navigationShell.goBranch,
//         indicatorColor: Theme.of(context).primaryColor,
//         animationDuration: const Duration(milliseconds: 0),
//         destinations: destinations
//             .map((destination) => NavigationDestination(
//                   icon: Icon(destination.icon),
//                   label: destination.label,
//                   tooltip: '',
//                   selectedIcon: Icon(
//                     destination.icon,
//                     color: Colors.white,
//                   ),
//                 ))
//             .toList(),
//       ),