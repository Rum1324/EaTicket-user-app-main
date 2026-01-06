class EaticketUser {
  EaticketUser({
    required this.uid,
    required this.email,
    this.displayName,
    this.username,
    this.refreshToken,
    this.getIdToken,
    this.photoURL,
  });

  final String uid;
  final String email;
  final String? displayName;
  final String? username;
  final String? refreshToken;
  final String? photoURL;
  final Function? getIdToken;
}
