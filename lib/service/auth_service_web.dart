import 'dart:developer';

import 'package:eaticket_user_app/provider/user_provider.dart';
import 'package:eaticket_user_app/service/auth_service/auth_service_importer.dart';
// import 'package:eaticket_user_app/service/auth_service_mobile.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in_web/google_sign_in_web.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthServiceWeb implements AuthServiceImporter {
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
  UserCredential? userCredential;
  // GoogleSignInPlugin の初期化
  late GoogleSignInPlugin? plugin;

  @override
  Future<UserCredential?> signInWithGoogle(
          BuildContext context) async =>
      null;

  @override
  Widget Function({GSIButtonConfiguration? configuration})? getSignInButton(
      WidgetRef ref) {
    _initGoogleSignInPlugin(ref);
    return plugin?.renderButton;
  }

  void _initGoogleSignInPlugin(WidgetRef ref) async {
    plugin = GoogleSignInPlugin();
    await plugin?.init(
        clientId:
            'YOUR_WEB_CLIENT_ID.apps.googleusercontent.com');
    await _listenToUserDataEvents();
    ref.read(userProvider.notifier).setTokenProvider(getToken);
  }

  // 認証情報の更新を監視
  Future<void> _listenToUserDataEvents() async {
    // plugin?.signInSilently();
    plugin?.userDataEvents?.listen((userData) async {
      // 認証情報が取得できない場合は何もしない
      if (userData == null) {
        return;
      }

      if (userData.idToken != null) {
        // final String idToken = userData.idToken!;
        // print(idToken);

        final signInTokenData = await plugin?.getTokens(email: userData.email);
        // print(signInTokenData!.idToken!);

        //  FirebaseAuth にログイン
        final auth = FirebaseAuth.instance;
        // log(userData.idToken!);
        userCredential = await auth.signInWithCredential(
          GoogleAuthProvider.credential(
            idToken: userData.idToken,
            accessToken: signInTokenData?.accessToken,
          ),
        );
        // print(result.user?.getIdToken());

        // final authService = AuthService();
        // authService.refreshAndStoreToken();
        refreshAndStoreToken();

        // print(await authService.getToken());
        // print(await result.user?.getIdToken());
        // print(result.credential!.accessToken!);
        // log(result.user.getIdTokenResult());
        // log(await auth.currentUser!.getIdToken() ??
        //     "No idToken were retrived.");
      }
    });
  }

  Future<void> refreshAndStoreToken() async {
    String? token = await userCredential!.user?.getIdToken(true);
    await secureStorage.write(key: 'token', value: token);
    await secureStorage.write(
        key: 'tokenDate', value: DateTime.now().toIso8601String());
  }

  @override
  Future<String?> getToken() async {
    try {
      String? token = await secureStorage.read(key: 'token');
      String? storedDate = await secureStorage.read(key: 'tokenDate');
      DateTime tokenDate;

      if (storedDate != null) {
        tokenDate = DateTime.parse(storedDate);

        DateTime now = DateTime.now();

        // トークンの有効期限を設定（Firebaseのデフォルトは約1時間）
        if (now.difference(tokenDate).inHours >= 1) {
          await refreshAndStoreToken();
          token = await secureStorage.read(key: 'token'); // 更新されたトークンを取得
        }
      } else {
        throw Exception("Failed reading tokenDate on getToken()");
      }
      // debugPrint('token: $token');

      return token;
    } catch (e) {
      log('Error getToken() : ${e.toString()}');
      return null;
    }
  }

  Future<void> deleteToken() async {
    await secureStorage.delete(key: 'token');
    await secureStorage.delete(key: 'tokenDate');
  }
}

AuthServiceImporter getAuthServiceImporter() => AuthServiceWeb();
