import 'package:auto_size_text/auto_size_text.dart';
import 'package:eaticket_user_app/constants/color.dart';
import 'package:eaticket_user_app/model/eaticket_user.dart';
import 'package:eaticket_user_app/model/payment_info.dart';
import 'package:eaticket_user_app/provider/eaticket_provider.dart';
import 'package:eaticket_user_app/provider/payment_status_provider.dart';
import 'package:eaticket_user_app/provider/user_provider.dart';
import 'package:eaticket_user_app/widgets/common/custom_app_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eaticket_user_app/model/menu.dart';
import 'package:eaticket_user_app/router/router.dart';
import 'package:eaticket_user_app/service/http_service.dart';
import 'package:eaticket_user_app/widgets/common/custom_qrcode.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PaymentCallbackFinishedOrderScreen extends ConsumerWidget {
  PaymentCallbackFinishedOrderScreen({
    super.key,
    // required this.paymentId,
    // required this.meal,
    // required this.deeplink
    // required this.paymentInfoMap,
  });

  // final String paymentId;
  // final Meal meal;
  // final String deeplink;
  // final PaymentInfoMap paymentInfoMap;
  final httpService = HTTPService();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userProvider);
    final paymentInfo = ref.read(paymentInfoProvider)!;

    return FutureBuilder(
        future: httpService.pollPaymentResult(
            context, user!, paymentInfo.paymentId),
        builder: (context, snapshot) {
          // if (snapshot.connectionState == ConnectionState.waiting) {
          //   // TODO follow design for loading screen
          //   return const Center(child: CircularProgressIndicator());
          // }
          if (snapshot.hasError) {
            return Text('Error: ${snapshot.error}');
          }
          if (snapshot.hasData) {
            ref
                .read(userEaticketProvider.notifier)
                .updateUserEaticket(context, user);
            return FinishedPaymentWidget(
              snapshot: snapshot,
              ref: ref,
              paymentInfo: paymentInfo,
            );
          } else {
            return paymentQRcodeWidget(context, paymentInfo.deeplink);
          }
        });
  }

  Column paymentQRcodeWidget(BuildContext context, String qrcodeData) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
              color: kErrorContainerColor,
              borderRadius: BorderRadius.circular(10)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 15),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Padding(
                  padding: EdgeInsets.only(right: 15),
                  child: SizedBox(
                      height: 35,
                      child:
                          Image(image: AssetImage('assets/img/warning.png'))),
                ),
                AutoSizeText(
                  '決済はまだ完了していません！',
                  textScaleFactor: 1.0,
                  maxLines: 1,
                  softWrap: false,
                  style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                      fontSize: 27,
                      color: kOnErrorContainerColor,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 30),
        SizedBox(
          height: 280,
          width: 280,
          child: Card(
            child: Center(
                child: CustomQRcode(
              body: qrcodeData,
            )),
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        const AutoSizeText('こちらのQRコードをPayPayで読み取り、\n決済を完了してください。',
            textAlign: TextAlign.center,
            maxLines: 2,
            style: TextStyle(fontSize: 27)
            ),
        // Padding(
        //   padding: const EdgeInsets.all(14.0),
        //   child: ElevatedButton(
        //       onPressed: () => onFinishPayment(context),
        //       child: const Text('Finish Payment')),
        // )
      ],
    );
  }
}

class FinishedPaymentWidget extends StatelessWidget {
  const FinishedPaymentWidget(
      {super.key,
      required this.snapshot,
      required this.ref,
      required this.paymentInfo});

  final AsyncSnapshot snapshot;
  final WidgetRef ref;
  final PaymentInfo paymentInfo;
  // final PaymentInfoMap paymentInfo;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: Future.delayed(const Duration(milliseconds: 2000)),
      builder: (BuildContext context, AsyncSnapshot snapshot2) {
        if (snapshot2.connectionState == ConnectionState.waiting) {
          return const Center(
            child: SizedBox(
                height: 70, width: 70, child: CircularProgressIndicator()),
          );
        } else {
          return paymentResultColumn(context, ref);
        }
      },
    );
  }

  Column paymentResultColumn(BuildContext context, WidgetRef ref) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 0, bottom: 8),
          child: CustomAppBar(title: '購入完了'),
        ),
        Text(
          paymentInfo.meal.displayTitle,
          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 5),
        SizedBox(
          height: 280,
          width: 280,
          child: Card(
            child: CustomQRcode(body: snapshot.data!.ticketHash),
          ),
        ),
        const SizedBox(
          height: 15,
        ),
        GestureDetector(
          onTap: () {
            GoRouter.of(context)
                .clearStackAndNavigate(context, Routes.myEaticketsPage);
            ref.watch(paymentInfoProvider.notifier).setPaymentStatus(true);
            context.go(Routes.menuPage);
            context.go(Routes.myEaticketsPage);
          },
          child: Container(
            width: 175,
            height: 50,
            decoration: BoxDecoration(
                color: kPrimaryContainerColor,
                border: Border.all(color: kPrimaryColor, width: 3),
                borderRadius: BorderRadius.circular(8)),
            child: const Center(
                child: Text(
              'My 食券に移動',
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: kPrimaryColor),
            )),
          ),
        ),
        const SizedBox(height: 15),
        const Text(
          'こちらのQRコードをカフェテリアのカウンターでご提示ください。\nデジタル食券はMy 食券ページまたはメールからも確認できます。',
          style: TextStyle(fontSize: 19),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
