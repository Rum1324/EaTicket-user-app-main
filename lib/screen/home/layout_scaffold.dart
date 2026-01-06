import 'dart:async';
import 'dart:developer';
import 'package:eaticket_user_app/app_config.dart';
import 'package:eaticket_user_app/constants/color.dart';
import 'package:eaticket_user_app/model/eaticket_user.dart';
import 'package:eaticket_user_app/provider/location_selection_provider.dart';
import 'package:eaticket_user_app/provider/payment_status_provider.dart';
import 'package:eaticket_user_app/provider/user_provider.dart';
import 'package:eaticket_user_app/router/router.dart';
import 'package:eaticket_user_app/screen/auth/auth_screen.dart';
import 'package:eaticket_user_app/screen/home/location_selection_page.dart';
import 'package:eaticket_user_app/service/auth_service/auth_service_importer.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class LayoutScaffold extends ConsumerStatefulWidget {
  const LayoutScaffold({
    required this.navigationShell,
    Key? key,
  }) : super(key: key ?? const ValueKey<String>('LayoutScaffold'));

  final StatefulNavigationShell navigationShell;

  @override
  ConsumerState<LayoutScaffold> createState() => _LayoutScaffoldState();
}

class _LayoutScaffoldState extends ConsumerState<LayoutScaffold> {
  // late Stream<User?> _userStream;
  // late StreamSubscription<User?> _userSubscription;
  late Stream _userStream;
  late StreamSubscription _userSubscription;
  final authService = AuthServiceImporter();

  @override
  void initState() {
    super.initState();
    if (AppConfig.skipAuth) {
      _userStream = Stream.value(EaticketUser(
        email: AppConfig.mockUserEmail,
        displayName: AppConfig.mockDisplayName,
        uid: AppConfig.mockUserId,
        username: AppConfig.mockUserName,
        refreshToken: "",
        photoURL: "",
        getIdToken: null,
      )).asBroadcastStream();
    } else {
      _userStream = FirebaseAuth.instance.authStateChanges();
    }
    _userSubscription = _userStream.listen((user) {});
  }

  @override
  void dispose() {
    _userSubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // return StreamBuilder<User?>(
    return StreamBuilder(
      stream: _userStream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          // スプラッシュ画面などに書き換えても良い
          return const LoadingScaffold();
        } else if (!context.mounted) {
          return const SizedBox.shrink();
        }
        if (snapshot.hasData) {
          // User が null でなない、つまりサインイン済みのホーム画面へ
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              ref.watch(userProvider.notifier).setUser(snapshot.data!);
              ref
                  .watch(userProvider.notifier)
                  .setTokenProvider(authService.getToken);
            }
          });
          return MainScaffold(
              navigationShell: widget.navigationShell, ref: ref);
          // if ref.read(locationSelectionProvider) is not none: return MainScaffold
          // else, return LocationSelectionPage, which then returns the MainScaffold.
        } else {
          // User が null である、つまり未サインインのサインイン画面へ
          return AuthScreen(
            authService: authService,
          );
        }
      },
    );
  }
}

class MainScaffold extends StatefulWidget {
  const MainScaffold({
    super.key,
    required this.navigationShell,
    required this.ref,
  });

  final StatefulNavigationShell navigationShell;
  final WidgetRef ref;
  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  late Timer dateTimer;
  String nowDate = DateFormat.MEd('ja').format(DateTime.now()).toString();

  void _onDateTimer(Timer timer) {
    var newDate = DateFormat.MEd('ja').format(DateTime.now()).toString();
    setState(() {
      nowDate = newDate;
    });
  }

  @override
  void initState() {
    super.initState();
    dateTimer = Timer.periodic(const Duration(hours: 1), _onDateTimer);
  }

  @override
  void dispose() {
    super.dispose();
    dateTimer.cancel();
  }

  @override
  Widget build(BuildContext context) {
    final isLocationSelected = widget.ref.watch(locationSelectionProvider);
    return Scaffold(
      body: isLocationSelected != null
          ? widget.navigationShell
          : const LocationSelectionPage(),
      // body: widget.navigationShell,
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        backgroundColor: kPrimaryContainerColor,
        toolbarHeight: 94,
        shape:
            const Border(bottom: BorderSide(color: kPrimaryColor, width: 2.5)),
        leadingWidth: MediaQuery.of(context).size.width,
        leading: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 35),
          child: GestureDetector(
            onTap: () => context.go(Routes.orderPage),
            child: Row(
              // mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 19.0),
                  child: Image.asset('assets/img/eaticket-logo2.png'),
                ),
                const SizedBox(
                  width: 12,
                ),
                Text(
                  '食券予約システム',
                  style: Theme.of(context)
                      .textTheme
                      .headlineLarge!
                      .copyWith(fontFamily: 'Makinas'),
                ),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8, right: 18),
                      child: Text(nowDate,
                          style: Theme.of(context).textTheme.headlineMedium),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SizedBox(
          width: 900,
          child: isLocationSelected != null
              ? _BottomNavigationBar(navigationShell: widget.navigationShell)
              : null),
    );
  }
}

class _BottomNavigationBar extends ConsumerStatefulWidget {
  const _BottomNavigationBar({
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  @override
  ConsumerState<_BottomNavigationBar> createState() =>
      __BottomNavigationBarState();
}

class __BottomNavigationBarState extends ConsumerState<_BottomNavigationBar> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: MediaQuery.of(context).size.width * 1,
        height: 80,
        margin:
            const EdgeInsets.only(right: 270, left: 270, bottom: 12, top: 15),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white, width: 2.8),
          borderRadius: BorderRadius.circular(42),
        ),
        clipBehavior: Clip.hardEdge,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(42),
          child: BottomNavigationBar(
            elevation: 0,
            enableFeedback: true,
            // landscapeLayout: BottomNavigationBarLandscapeLayout.spread,
            backgroundColor: kPrimaryColor,
            iconSize: 40,
            selectedLabelStyle:
                const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            unselectedFontSize: 12,
            selectedItemColor: Colors.white,
            onTap: customGoBranch,
            currentIndex: widget.navigationShell.currentIndex,
            items: const [
              BottomNavigationBarItem(
                  activeIcon: Icon(Icons.shopping_cart),
                  icon: Icon(Icons.shopping_cart_outlined),
                  label: "ORDER"),
              BottomNavigationBarItem(
                  activeIcon: Icon(Icons.restaurant),
                  icon: Icon(Icons.restaurant_outlined),
                  label: "MENU"),
              BottomNavigationBarItem(
                  activeIcon: Icon(Icons.person),
                  icon: Icon(Icons.person_outline_outlined),
                  label: "MY 食券"),
            ],
          ),
        ),
      ),
    );
  }

  void customGoBranch(int index, {bool initialLocation = false}) {
    final paymentInfo = ref.watch(paymentInfoProvider);
    if (paymentInfo != null) {
      log(paymentInfo.paymentStatus.toString());
    }
    if (paymentInfo?.paymentStatus == true ||
        index == widget.navigationShell.currentIndex && index == 0) {
      // log('initialLocation called');
      context.go(Routes.orderPage);
      ref.read(paymentInfoProvider.notifier).setPaymentStatus(false);
      return;
    } else if (index == widget.navigationShell.currentIndex && index == 1) {
      context.go(Routes.menuPage);
    } else if (index == widget.navigationShell.currentIndex && index == 2) {
      context.go(Routes.myEaticketsPage);
      return;
    }
    widget.navigationShell.goBranch(index);
  }
}

class LoadingScaffold extends StatelessWidget {
  const LoadingScaffold({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
