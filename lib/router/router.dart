import 'package:eaticket_user_app/model/eaticket.dart';
import 'package:eaticket_user_app/model/menu.dart';
import 'package:eaticket_user_app/screen/auth/auth_screen.dart';
import 'package:eaticket_user_app/screen/home/layout_scaffold.dart';
import 'package:eaticket_user_app/screen/home/location_selection_page.dart';
import 'package:eaticket_user_app/screen/menu/weekly_menu_page.dart';
import 'package:eaticket_user_app/screen/order/order_menu_page.dart';
import 'package:eaticket_user_app/screen/mypage/my_eaticket_details_page.dart';
import 'package:eaticket_user_app/screen/mypage/my_eaticket_page.dart';
import 'package:eaticket_user_app/screen/order/payment_callback_page.dart';
import 'package:eaticket_user_app/screen/order/payment_page.dart';
import 'package:eaticket_user_app/screen/order/order_new_page.dart';
import 'package:eaticket_user_app/service/auth_service/auth_service_importer.dart';
import 'package:eaticket_user_app/widgets/common/home_navigation_rail.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_framework/responsive_framework.dart';

class Routes {
  Routes._();
  static const String authenticationPage = '/authentication';
  static const String locationSelectionPage = '/location-selection';
  static const String orderPage = '/order';
  static const String newOrderPage = 'newOrder';
  static const String nestedNewOrderPage = '/order/newOrder';
  static const String paymentPage = 'payment';
  static const String nestedPaymentPage = '/order/payment';
  static const String paymentCallbackFinishedOrderPage = 'payment-callback';
  static const String nestedFinishedOrderPage = '/order/payment-callback';
  static const String menuPage = '/menu';
  static const String myEaticketsPage = '/my_eatickets';
  static const String eaticketDetailPage = 'detail';
  static const String nestedEaticketDetailPage = '/my_eatickets/detail';
}

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

final router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    // initialLocation: Routes.locationSelectionPage,
    initialLocation: Routes.orderPage,
    errorBuilder: (context, state) => const Scaffold(
          body: Center(
            child: Text('Page not found'),
          ),
        ),
    routes: [
      GoRoute(
        path: Routes.authenticationPage,
        builder: (context, state) => AuthScreen(
          authService: state.extra as AuthServiceImporter,
          // signInFunction: state.extra as Function,
          // signInHandlerMap: state.extra as SignInHandlerMap,
        ),
      ),
      // GoRoute(
      //   path: Routes.locationSelectionPage,
      //   builder: (context, state) => const LocationSelectionPage(),
      // ),
      StatefulShellRoute.indexedStack(
          branches: [
            // StatefulShellBranch(routes: const [
            //   GoRoute(
            //     path: Routes.locationSelectionPage,
            //     builder: (context, state) => const LocationSelectionPage(),
            //   )
            // ]),
            StatefulShellBranch(routes: [
              GoRoute(
                  path: Routes.orderPage,
                  builder: (context, state) => const OrderPage(),
                  routes: [
                    GoRoute(
                      path: Routes.newOrderPage,
                      builder: (context, state) =>
                          NewOrderPage(menuMeal: state.extra as MenuMeal),
                    ),
                    GoRoute(
                      path: Routes.paymentPage,
                      builder: (context, state) =>
                          PaymentPage(meal: state.extra as Meal),
                    ),
                    GoRoute(
                        path: Routes.paymentCallbackFinishedOrderPage,
                        builder: (context, state) =>
                            PaymentCallbackFinishedOrderScreen(
                                // meal: state.extra as Meal,
                                // paymentInfoMap:
                                //     state.extra as PaymentInfoMap
                                ))
                  ]),
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                path: Routes.menuPage,
                builder: (context, state) => const WeeklyMenuPage(),
              )
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                  path: Routes.myEaticketsPage,
                  builder: (context, state) => const MyEaticketScreen(),
                  routes: [
                    GoRoute(
                      path: Routes.eaticketDetailPage,
                      builder: (context, state) => EaticketDetailPage(
                        eaticket: state.extra as Eaticket,
                      ),
                    )
                  ])
            ]),
            // StatefulShellBranch(routes: [
            // ]),
          ],
          builder: (context, state, navigationShell) =>
              ResponsiveBreakpoints.builder(
                  child: LayoutScaffold(navigationShell: navigationShell),
                  breakpoints: [
                    const Breakpoint(start: 0, end: 450, name: MOBILE),
                    const Breakpoint(start: 451, end: 800, name: TABLET),
                    const Breakpoint(start: 801, end: 1920, name: DESKTOP),
                    const Breakpoint(
                        start: 1921, end: double.infinity, name: '4K'),
                  ]))
    ]);

extension GoRouterExtension on GoRouter {
  void clearStackAndNavigate(BuildContext context, String path) {
    while (GoRouter.of(context).canPop()) {
      GoRouter.of(context).pop();
    }
    GoRouter.of(context).pushReplacement(path);
  }
}
// routes: [
//       ShellRoute(
//           pageBuilder: (context, state, child) => CustomTransitionPage(
//               child: child,
//               transitionsBuilder:
//                   (context, animation, secondaryAnimation, child) =>
//                       HomeNavigationRail(child: child),
//               transitionDuration: const Duration(milliseconds: 0)),
//           routes: [
//             GoRoute(
//                 path: Routes.menuPage,
//                 builder: (context, state) => const MenuPage(),
//                 routes: [
//                   GoRoute(
//                     path: Routes.newOrderPage,
//                     builder: (context, state) =>
//                         NewOrderPage(meal: state.extra as Meal),
//                   ),
//                   GoRoute(
//                     path: Routes.paymentPage,
//                     builder: (context, state) =>
//                         PaymentPage(meal: state.extra as Meal),
//                   ),
//                   GoRoute(
//                     path: Routes.finishedOrderPage,
//                     builder: (context, state) =>
//                         FinishOrderScreen(meal: state.extra as Meal),
//                   )
//                 ]),
//             GoRoute(
//                 path: Routes.myEaticketsPage,
//                 // builder: (context, state) => MyEaticketScreen(),
//                 pageBuilder: (context, state) => CustomTransitionPage(
//                     child: MyEaticketScreen(),
//                     transitionsBuilder:
//                         (context, animation, secondaryAnimation, child) =>
//                             child,
//                     transitionDuration: const Duration(milliseconds: 0)),
//                 routes: [
//                   GoRoute(
//                     path: Routes.eaticketDetailPage,
//                     builder: (context, state) => EaticketDetailPage(
//                       eaticket: state.extra as Eaticket,
//                     ),
//                   )
//                 ])
//           ])
//     ]
