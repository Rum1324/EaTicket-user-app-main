// import 'dart:io' show Platform;

// import 'package:eaticket_user_app/provider/user_provider.dart';
// import 'package:eaticket_user_app/router/router.dart';
// import 'package:eaticket_user_app/screen/auth/auth_screen.dart';
// import 'package:eaticket_user_app/screen/home/layout_scaffold.dart';
// import 'package:eaticket_user_app/service/auth_service.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';

// class AuthManager extends ConsumerStatefulWidget {
//   const AuthManager({super.key, required this.navigationShell});

//   final dynamic navigationShell;

//   @override
//   ConsumerState<AuthManager> createState() => _AuthManagerState();
// }

// class _AuthManagerState extends ConsumerState<AuthManager> {
//   // String activePage = 'menu_screen';
//   bool isSignedIn = false;
//   late User? currentUser;
//   // Authentication
//   final authService = AuthService();

//   dynamic _handleSignIn(BuildContext context) async {
//     currentUser = await authService.signInWithGoogle(context: context);
//     if (currentUser != null) {
//       setState(() {
//         isSignedIn = true;
//       });
//     }
//   }

//   // TODO Riverpod management

//   late Widget activePageContent;

//   final String platform = kIsWeb ? 'web' : Platform.operatingSystem;

//   @override
//   Widget build(BuildContext context) {
//     // return activePageContent;
//     return StreamBuilder<User?>(
//       stream: FirebaseAuth.instance.authStateChanges(),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           // スプラッシュ画面などに書き換えても良い
//           return const SizedBox();
//         }
//         if (snapshot.hasData) {
//           // User が null でなない、つまりサインイン済みのホーム画面へ
//           WidgetsBinding.instance.addPostFrameCallback((_) {
//             ref.read(userProvider.notifier).setUser(snapshot.data!);
//           });
//           // return LayoutScaffold(navigationShell: widget.navigationShell);
//           context.go(Routes.menuPage);
//           // user: snapshot.data!,
//         }
//         // User が null である、つまり未サインインのサインイン画面へ
//         return AuthScreen(
//           signInFunction: _handleSignIn,
//         );
//       },
//     );
//   }
// }
