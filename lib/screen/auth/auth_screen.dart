import 'package:auto_size_text/auto_size_text.dart';
import 'package:eaticket_user_app/constants/color.dart';
// import 'package:eaticket_user_app/service/auth_service.dart';
// import 'package:eaticket_user_app/service/auth_service_web.dart';
import 'package:eaticket_user_app/service/auth_service/auth_service_importer.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignInHandlerMap {
  SignInHandlerMap({
    required this.signInFunction,
  }
      // required this.signInButton
      );
  final Function signInFunction;
  // final Widget Function({GSIButtonConfiguration? configuration})? signInButton;
}

class AuthScreen extends ConsumerWidget {
  const AuthScreen({super.key, required this.authService});

  final AuthServiceImporter authService;

  _handleSignInNative(BuildContext context) async {
    await authService.signInWithGoogle(context);
  }

  Widget _handleSignInWebWidget(WidgetRef ref) {
    // final widgetFunc = authServiceWeb.getSignInButton(ref);
    final widgetFunc = authService.getSignInButton(ref);
    return widgetFunc != null
        ? widgetFunc()
        : const Text('Error building Google Sign-In button widget');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Card(
              color: kPrimaryContainerColor,
              elevation: 0,
              shape: RoundedRectangleBorder(
                  side: const BorderSide(color: kPrimaryColor, width: 2.2),
                  borderRadius: BorderRadius.circular(8)),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 40, horizontal: 50),
                child: Column(
                  children: [
                    const SizedBox(
                      height: 8,
                    ),
                    const SizedBox(
                      height: 90,
                      child: Image(
                        image: AssetImage('assets/img/eaticket-logo2.png'),
                      ),
                    ),
                    const SizedBox(height: 20),
                    AutoSizeText(
                      '食券予約システム',
                      style: Theme.of(context)
                          .textTheme
                          .displayMedium!
                          .copyWith(fontFamily: 'Makinas'),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 35),
            ...signInWidget(context, ref),
            const SizedBox(height: 70),
            const WarningText(),
            // const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  List<Widget> signInWidget(BuildContext context, WidgetRef ref) {
    return kIsWeb
        ? [_handleSignInWebWidget(ref)]
        : [
            Text(
              'ログイン',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(
              height: 18,
            ),
            GestureDetector(
                onTap: () {
                  _handleSignInNative(context);
                },
                child: signInButton())
          ];
  }

  Container signInButton() {
    return Container(
      width: 68,
      decoration: BoxDecoration(
        color: kPrimaryContainerColor,
        borderRadius: BorderRadius.circular(7.0),
        boxShadow: const [
          BoxShadow(
              color: Colors.black12,
              offset: Offset(5, 5),
              blurRadius: 5.0,
              spreadRadius: 1.0)
        ],
      ),
      child: const Padding(
        padding: EdgeInsets.all(13.0),
        child: Image(
          image: AssetImage('assets/img/Google_logo.png'),
        ),
      ),
    );
  }
}

class WarningText extends StatelessWidget {
  const WarningText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: kErrorContainerColor,
          borderRadius: BorderRadius.circular(11.0)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 18),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: SizedBox(
                  height: 35,
                  child: Image(image: AssetImage('assets/img/warning.png'))),
            ),
            AutoSizeText(
              'ご利用にはPayPayのアカウントが必要です。',
              textScaleFactor: 1.0,
              maxLines: 1,
              softWrap: false,
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium!
                  .copyWith(color: kOnErrorContainerColor),
            ),
          ],
        ),
      ),
    );
  }
}
