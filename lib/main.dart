import 'dart:developer';

import 'package:eaticket_user_app/constants/color.dart';
import 'package:eaticket_user_app/firebase_options.dart';
import 'package:eaticket_user_app/router/router.dart';
import 'package:eaticket_user_app/constants/custom_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  initializeDateFormatting('fr_FR', null)
      .then((_) => runApp(const ProviderScope(child: MyApp())));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersiveSticky,
      overlays: [SystemUiOverlay.top],
    );

    return MaterialApp.router(
      color: kSecondaryContainerColor,
      routerConfig: router,
      title: 'Eaticket Kitchen App',
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      // home: const ScreenManager(),
      // home: MenuScreen(),
    );
  }
}

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       home: SignUpScreen(),
//     );
//   }
// }

// class SignUpScreen extends StatefulWidget {
//   const SignUpScreen({super.key});

//   @override
//   State<SignUpScreen> createState() => _SignUpScreenState();
// }

// class _SignUpScreenState extends State<SignUpScreen> {
//   late GoogleSignInPlugin? plugin;

//   @override
//   void initState() {
//     super.initState();
//     initGoogleSignInPlugin(); // await を使わずに非同期処理を「開始」する
//   }

//   // GoogleSignInPlugin の初期化
//   void initGoogleSignInPlugin() async {
//     plugin = GoogleSignInPlugin();
//     await plugin?.init(
//         clientId:
//             '51914263881-60slri54i4ekkrvjvfs4lmp7dtl9dten.apps.googleusercontent.com');
//     await listenToUserDataEvents();
//   }

//   // 認証情報の更新を監視
//   Future<void> listenToUserDataEvents() async {
//     plugin?.userDataEvents?.listen((userData) async {
//       // 認証情報が取得できない場合は何もしない
//       if (userData == null) {
//         return;
//       }

//       if (userData.idToken != null) {
//         final signInTokenData = await plugin?.getTokens(email: userData.email);

//         //  FirebaseAuth にログイン
//         final auth = FirebaseAuth.instance;
//         await auth.signInWithCredential(
//           GoogleAuthProvider.credential(
//             idToken: userData.idToken,
//             accessToken: signInTokenData?.accessToken,
//           ),
//         );
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) => Scaffold(
//         appBar: AppBar(
//           title: const Text('ログイン画面'),
//         ),
//         body: Center(
//           child: plugin?.renderButton(), // Google SignIn ボタンを表示
//         ),
//       );
// }
