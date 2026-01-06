import 'package:eaticket_user_app/model/menu.dart';

class PaymentInfo {
  const PaymentInfo(
      {required this.paymentStatus,
      required this.meal,
      required this.paymentId,
      required this.deeplink});

  final bool paymentStatus;
  final Meal meal;
  final String paymentId;
  final String deeplink;
}
