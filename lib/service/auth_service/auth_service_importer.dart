import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:eaticket_user_app/service/auth_service/auth_service_stub.dart'
    // ignore: uri_does_not_exist
    if (dart.library.html) 'package:eaticket_user_app/service/auth_service_web.dart'
    // ignore: uri_does_not_exist
    if (dart.library.io) 'package:eaticket_user_app/service/auth_service_mobile.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract class AuthServiceImporter {
  Future<UserCredential?> signInWithGoogle(BuildContext context);
  Widget Function()? getSignInButton(
      WidgetRef ref);
  Future<String?> getToken();

  factory AuthServiceImporter() => getAuthServiceImporter();
}
