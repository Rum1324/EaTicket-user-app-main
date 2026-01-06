import 'package:eaticket_user_app/model/eaticket_user.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserNotifier extends StateNotifier<EaticketUser?> {
  UserNotifier() : super(EaticketUser(uid: 'userid', email: 'email'));

  void setUser(dynamic user) {
    state = EaticketUser(
      email: user.email!,
      displayName: user.displayName,
      uid: user.uid,
      username: user.email!.split('@')[0],
      refreshToken: user.refreshToken,
      photoURL: user.photoURL,
      getIdToken: state?.getIdToken,
    );
  }

  void setTokenProvider(Function getToken) {
    if (state != null) {
      state = EaticketUser(
        email: state!.email,
        displayName: state!.displayName,
        uid: state!.uid,
        username: state!.username,
        refreshToken: state!.refreshToken,
        photoURL: state!.photoURL,
        getIdToken: getToken,
      );
    }
  }
}

final userProvider =
    StateNotifierProvider<UserNotifier, EaticketUser?>((ref) => UserNotifier());
