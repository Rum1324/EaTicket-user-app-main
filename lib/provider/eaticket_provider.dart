import 'package:eaticket_user_app/model/eaticket.dart';
import 'package:eaticket_user_app/model/eaticket_user.dart';
import 'package:eaticket_user_app/provider/user_provider.dart';
import 'package:eaticket_user_app/service/http_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserEaticketNotifier extends StateNotifier<List<Eaticket>?> {
  UserEaticketNotifier() : super(null);

  final httpService = HTTPService();

  void invalidateTicket(Eaticket updatedEaticket) {
    if (state == null) return;

    state = state!.map((ticket) {
      if (ticket.ticketId == updatedEaticket.ticketId) {
        return updatedEaticket;
      }
      return ticket;
    }).toList();
  }

  Future<void> updateUserEaticket(
      BuildContext? context, EaticketUser user) async {
    state = await httpService.fetchUserEatickets(context, user);
  }
}

final userEaticketProvider =
    StateNotifierProvider<UserEaticketNotifier, List<Eaticket>?>((ref) {
  final notifier = UserEaticketNotifier();
  notifier.updateUserEaticket(null, ref.read(userProvider)!);
  return notifier;
});
