import 'package:eaticket_user_app/model/menu.dart';
import 'package:eaticket_user_app/model/payment_info.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PaymentInfoProvider extends StateNotifier<PaymentInfo?> {
  PaymentInfoProvider() : super(null);

  void setPaymentInfo(
      {bool paymentStatus = false,
      required Meal meal,
      required String paymentId,
      required String deeplink}) {
    state = PaymentInfo(
        paymentStatus: paymentStatus,
        meal: meal,
        paymentId: paymentId,
        deeplink: deeplink);
  }

  void setPaymentStatus(bool status) {
    if (state != null) {
      state = PaymentInfo(
          paymentStatus: status,
          meal: state!.meal,
          paymentId: state!.paymentId,
          deeplink: state!.deeplink);
    }
  }
}

final paymentInfoProvider =
    StateNotifierProvider<PaymentInfoProvider, PaymentInfo?>(
        (ref) => PaymentInfoProvider());
