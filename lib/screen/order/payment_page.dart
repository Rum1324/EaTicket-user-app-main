import 'package:eaticket_user_app/model/menu.dart';
import 'package:eaticket_user_app/provider/payment_status_provider.dart';
import 'package:eaticket_user_app/provider/user_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:eaticket_user_app/router/router.dart';
import 'package:eaticket_user_app/service/http_service.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PaymentPage extends ConsumerWidget {
  const PaymentPage(
      {super.key,
      //  required this.paymentInfoMap,
      required this.meal});
  final Meal meal;
  // final PaymentInfoMap paymentInfoMap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userProvider);

    // WidgetsBinding.instance.addPostFrameCallback(
    //     (timeStamp) => context.go(Routes.nestedFinishedOrderPage));

    return FutureBuilder(
      future: HTTPService().newPayment(context, user!, meal),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return paymentLoadingWidget(context);
        }
        if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        }
        if (!snapshot.hasData) {
          return const Text(
              "Error: future(payment qrcode data) returned with some error(or null)");
        }
        WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
          ref.read(paymentInfoProvider.notifier).setPaymentInfo(
              meal: meal,
              paymentId: snapshot.data!['paymentId']!,
              deeplink: snapshot.data!['deeplink']!);
          context.go(
            Routes.nestedFinishedOrderPage,
            // extra: PaymentInfoMap(
            //     meal: meal,
            //     paymentId: snapshot.data!['paymentId']!,
            //     deeplink: snapshot.data!['deeplink']!)
          );
        });
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  Column paymentLoadingWidget(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '決済を処理中',
          style: Theme.of(context)
              .textTheme
              .displaySmall!
              .copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 70),
        const CircularProgressIndicator(),
        const SizedBox(height: 70),
        Text(
          '画面を動かさないでください。',
          style: Theme.of(context).textTheme.headlineLarge,
          textAlign: TextAlign.center,
        )
      ],
    );
  }
}
