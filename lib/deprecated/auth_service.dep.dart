import 'dart:developer';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  // GoogleSignInインスタンスを取得
  // scopeにはAPIを通して操作できるユーザのリソースを指定する、以下のページを参照
  // https://developers.google.com/identity/protocols/oauth2/scopes?hl=ja#fcm
  String? _clientId; // Declare _clientId outside the if-else block

  // Googleサインインメソッド
  Future<User?> signInWithGoogle({required BuildContext context}) async {
    try {
      if (kIsWeb) {
        _clientId =
            'YOUR_WEB_CLIENT_ID.apps.googleusercontent.com';
      } else if (Platform.isIOS || Platform.isMacOS) {
        _clientId =
            'YOUR_IOS_CLIENT_ID.apps.googleusercontent.com';
      } else {
        _clientId =
            'YOUR_WEB_CLIENT_ID.apps.googleusercontent.com';
      }

      final GoogleSignIn googleSignIn =
          GoogleSignIn(clientId: _clientId, scopes: [
        'email',
        // 例えば、Google Calendarの情報を操作するには、ここに範囲を記載する
        // https://www.googleapis.com/auth/calendar.readonly,
        // https://www.googleapis.com/auth/calendar.events,
      ]);

      // Googleサインインを実行
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        // キャンセルされた場合はnullを返す
        print('login returned null');
        return null;
      }

      // Googleの認証情報を取得
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      // Firebase用の資格情報を作成
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Firebaseに認証情報を登録
      final UserCredential userCredential =
          await _auth.signInWithCredential(credential);
      final User? user = userCredential.user;

      // setState(() {
      //   // ログインしたユーザー情報を取得し画面更新
      //   _user = user;
      // });
      print(user);
      return user;
      // } on FirebaseAuthException catch (e) {
      //   if (e.code == 'invalid-credential') {
      //     if (context.mounted) {
      //       ScaffoldMessenger.of(context).showSnackBar(AuthService.customSnackBar(
      //           content:
      //               'Error occured using Google Sign-In(invalid credential). Try Again.'));
      //     }
      //     print('Invalid Credential!');
      //     return null;
      //   }
    } catch (e) {
      log("Error during Google Sign In: $e");
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(AuthService.customSnackBar(content: 'Error: $e'));
      }
      return null;
    }
  }

  Future<void> signOutWithGoogle({required BuildContext context}) async {
    log('Log out!');
    if (kIsWeb) {
      _clientId =
          'YOUR_WEB_CLIENT_ID.apps.googleusercontent.com';
    } else if (Platform.isIOS || Platform.isMacOS) {
      _clientId =
          'YOUR_IOS_CLIENT_ID.apps.googleusercontent.com';
    } else {
      _clientId =
          'YOUR_WEB_CLIENT_ID.apps.googleusercontent.com';
    }
    final GoogleSignIn googleSignIn = GoogleSignIn(
      clientId: _clientId,
    );

    try {
      if (kIsWeb) {
        await FirebaseAuth.instance.signOut();
      }
      // MACだと下が必要
      await FirebaseAuth.instance.signOut();
      await googleSignIn.signOut();
    } catch (e) {
      log('$e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          AuthService.customSnackBar(
            content: 'Error signing out. Try again.',
          ),
        );
      }
    }
  }

  static SnackBar customSnackBar({required String content}) {
    return SnackBar(
      backgroundColor: Colors.black,
      content: Text(
        content,
        style: const TextStyle(color: Colors.redAccent, letterSpacing: 0.5),
      ),
    );
  }
}

// GoogleSignInAccount? currentUser;
//   final GoogleSignIn _googleSignIn = GoogleSignIn(
//     clientId:
//         'YOUR_WEB_CLIENT_ID.apps.googleusercontent.com',
//     scopes: [
//       'email',
//       'https://www.googleapis.com/auth/userinfo.profile',
//     ],
//   );

//   Future<void> _handleSignIn() async {
//     try {
//       print("Signin started!!");
//       await _googleSignIn.signIn();
//       // You can now use _currentUser to access user details.
//     } catch (error) {
//       print('Sign in failed: $error');
//     }
//   }

//   Future<void> _handleSignOut() => _googleSignIn.disconnect();

//   @override
//   void initState() {
//     super.initState();
//     // Listen for changes to the current user.
//     _googleSignIn.onCurrentUserChanged.listen((GoogleSignInAccount? account) {
//       setState(() {
//         currentUser = account;
//         isSignedIn = true;
//         print("Logged in user:");
//         print(currentUser!.email);
//       });
//     });
//     // Attempt to sign in silently upon app start.
//     _googleSignIn.signInSilently();
//     isSignedIn = currentUser != null;
//   }