// Is this file not used?

import 'dart:developer';
import 'dart:io';

import 'package:eaticket_user_app/app_config.dart';
import 'package:eaticket_user_app/service/auth_service/auth_service_importer.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
// import 'package:google_sign_in_web/google_sign_in_web.dart';

class AuthServiceApp implements AuthServiceImporter {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();

  String? _clientId;

  @override
  Future<UserCredential?> signInWithGoogle(BuildContext context) async {
    try {
      print("Hello world");
      debugPrint("Hello world!!!");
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

      final googleSignIn = GoogleSignIn(clientId: _clientId, scopes: [
        'email',
        // 'https://www.googleapis.com/auth/contacts.readonly',
      ]);
      debugPrint(googleSignIn.toString());
      final res = await googleSignIn.requestScopes(['email']);
      final GoogleSignInAccount? googleUser;
      if (kIsWeb || res) {
        googleUser = await googleSignIn.signInSilently();
      } else {
        googleUser = await googleSignIn.signIn();
      }
      final googleAuth = await googleUser!.authentication;
      final credential = GoogleAuthProvider.credential(
          // accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken);
      UserCredential userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);

      if (userCredential.additionalUserInfo!.isNewUser) {
        debugPrint("新規ユーザー");
      } else {
        debugPrint("既存ユーザー");
      }

      await refreshAndStoreToken();

      return userCredential;
    } on FirebaseException catch (e) {
      log(e.message!);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            AuthServiceApp.customSnackBar(content: 'Firebase Exception: $e'));
      }
    } catch (e) {
      log("Error during Google Sign In: $e");
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(AuthServiceApp.customSnackBar(content: 'Error: $e'));
      }
    }
    return null;
  }

  Future<void> signOutWithGoogle({required BuildContext context}) async {
    try {
      await deleteToken();
      await FirebaseAuth.instance.signOut();
    } catch (e) {
      log('$e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          AuthServiceApp.customSnackBar(
            content: 'Error signing out. Try again.',
          ),
        );
      }
    }
  }

  @override
  Widget Function()? getSignInButton(WidgetRef ref) =>
      ({configuration}) => const Placeholder();

  Future<void> refreshAndStoreToken() async {
    User? user = _auth.currentUser;
    String? token = await user?.getIdToken(true);
    await secureStorage.write(key: 'token', value: token);
    await secureStorage.write(
        key: 'tokenDate', value: DateTime.now().toIso8601String());
  }

  @override
  Future<String?> getToken() async {
    try {
      String? token = await secureStorage.read(key: 'token');
      if (token == null) {
        return null;
      }
      String? storedDate = await secureStorage.read(key: 'tokenDate');
      if (storedDate == null) {
        return null;
      }

      DateTime tokenDate = DateTime.parse(storedDate);
      DateTime now = DateTime.now();

      // トークンの有効期限を設定（Firebaseのデフォルトは約1時間）
      if (now.difference(tokenDate).inHours >= 1) {
        await refreshAndStoreToken();
        token = await secureStorage.read(key: 'token'); // 更新されたトークンを取得
      }
      if (AppConfig.logIdToken) debugPrint('token: $token');

      return token;
    } catch (e) {
      log(e.toString());
      return null;
    }
  }

  Future<void> deleteToken() async {
    await secureStorage.delete(key: 'token');
    await secureStorage.delete(key: 'tokenDate');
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

AuthServiceImporter getAuthServiceImporter() => AuthServiceApp();
