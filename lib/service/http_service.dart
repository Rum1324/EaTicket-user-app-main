import 'dart:async';
import 'dart:developer';
import 'package:eaticket_user_app/app_config.dart';
import 'package:eaticket_user_app/data/mock_eaticket_data.dart';
import 'package:eaticket_user_app/data/mock_meal_data.dart';
import 'package:eaticket_user_app/model/eaticket.dart';
import 'package:eaticket_user_app/model/eaticket_user.dart';
import 'package:eaticket_user_app/model/location_selection.dart';
import 'package:eaticket_user_app/model/menu.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class HTTPService {
  void showSnackBar(BuildContext context, String msg) {
    log(msg);
    if (context.mounted) {
      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          backgroundColor: Colors.black,
          content: Text(
            msg,
            style: const TextStyle(color: Colors.redAccent, letterSpacing: 0.5),
          ),
        ));
      });
    }
  }

  Future<List<MenuMeal>?> fetchAvailableMenu(BuildContext? context) async {
    try {
      final response = await http
          .get(Uri.parse('${AppConfig.serverAddress}/menu/available/'));
      final decodedResponse = utf8.decode(response.bodyBytes);
      final List<dynamic> parsedJson = jsonDecode(decodedResponse);
      log(parsedJson.toString());

      if (response.statusCode == 200) {
        // return parsedJson.map((json) => Meal.fromJson(json)).toList();
        return MenuMeal.createMenuMeals(parsedJson);
      } else {
        log('Status Code: ${response.statusCode.toString()}');
        log(response.body);
        if (context != null && context.mounted) {
          showSnackBar(context, response.body);
        }
      }
    } catch (e) {
      log(e.toString());
      if (context != null && context.mounted) {
        showSnackBar(context, e.toString());
      }
    }
    return null;
  }

  Future<List<Eaticket>?> fetchUserEatickets(
      BuildContext? context, EaticketUser user) async {
    if (AppConfig.skipAuth) {
      return mockEatickets;
    } else {
      try {
        final userid = user.uid;
        final idToken = await user.getIdToken!();
        final response = await http.get(
            Uri.parse('${AppConfig.serverAddress}/eaticket/id/$userid/'),
            // Uri.parse('http://127.0.0.1:8000/eaticket/id/$userid'),
            headers: {
              'Accept': 'application/json',
              'Authorization': 'Bearer $idToken'
            });
        final decodedResponse = utf8.decode(response.bodyBytes);
        if (decodedResponse.contains("error")) {
          throw Exception(decodedResponse.toString());
        }
        final List<dynamic> parsedJson = jsonDecode(decodedResponse);
        if (response.statusCode == 200) {
          List<Eaticket> eatickets =
              parsedJson.map((json) => Eaticket.fromJson(json)).toList();
          return eatickets;
        } else {
          log('Status Code: ${response.statusCode.toString()}');
          log(response.body);
          if (context != null && context.mounted) {
            showSnackBar(context, response.body);
          }
        }
      } catch (e) {
        log(e.toString());
        if (context != null && context.mounted) {
          showSnackBar(context, e.toString());
        }
      }
      return null;
    }
  }

  Future<Map<String, String>?> newPayment(
    BuildContext context,
    EaticketUser user,
    Meal meal,
    // MealSize size,
  ) async {
    if (AppConfig.skipAuth) {
    } else {
      final String ticketType = meal.mealType.name;
      final uid = user.uid;
      final idToken = await user.getIdToken!();
      log('${user.uid} started new payment!');
      final response = await http.post(
          Uri.parse(
              '${AppConfig.serverAddress}/payment/new/$uid/$ticketType/${meal.size.name}/'),
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer $idToken'
          });
      log('Result!!!: ${response.toString()}');

      final decodedResponse = utf8.decode(response.bodyBytes);
      // log("decodedResponse: ${decodedResponse.toString()}");
      final parsedJson = jsonDecode(decodedResponse);

      if (response.statusCode == 201) {
        // log("parsedJson: ${parsedJson.toString()}");
        // I think it should be body['results']
        return {
          'paymentId': parsedJson['data']['payment_id'],
          'deeplink': parsedJson['data']['payment_url']
        };
      } else {
        if (context.mounted) {
          showSnackBar(context, '${response.statusCode} - ${response.body}');
        }
        return null;
      }
    }
    return null;
  }

  Future<Eaticket?> pollPaymentResult(
      BuildContext context, EaticketUser user, String paymentId) async {
    final idToken = await user.getIdToken!();
    final DateTime startTime = DateTime.now();
    Completer<Eaticket> completer = Completer();
    Eaticket? eaticket;

    Timer.periodic(const Duration(seconds: 3), (timer) async {
      try {
        final response = await http.get(
            Uri.parse(
                "${AppConfig.serverAddress}/payment/finished/$paymentId/"),
            headers: {
              'Accept': 'application/json',
              'Authorization': 'Bearer $idToken'
            });
        final decodedResponse = utf8.decode(response.bodyBytes);
        if (response.statusCode == 200) {
          final Map<String, dynamic> parsedJson = jsonDecode(decodedResponse);
          log('http_service: ${parsedJson.toString()}');

          if (parsedJson["is_finished"] == true) {
            eaticket = Eaticket.fromJson(parsedJson['ticket']);
            timer.cancel();
            if (!completer.isCompleted) {
              completer.complete(eaticket);
            }
          } else {
            log("debug: polling continuing...");
          }
        } else if (response.statusCode == 425) {
          // TODO proper error logging
          log("[ERROR!!] payment polling returned status code 425");
        } else {
          log("error in polling status code");
          final body = json.decode(response.body);
          log('Not Good Status Code. $body');
          timer.cancel();
          completer.completeError(body);
        }
      } catch (e) {
        log('Polling error: $e');
        if (timer.isActive) {
          timer.cancel();
        }
        completer.completeError(e);
      }

      if (DateTime.now().difference(startTime).inSeconds > 180) {
        timer.cancel();
        throw Exception('Timeout: Polling exceeded 3 minutes');
      }
    });
    return completer.future;
  }
}
