import 'package:eaticket_user_app/constants/color.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/foundation.dart';

// class ThemeService {
//   ThemeData getThemeData() {
//     if (kIsWeb) {

//     }

//   }
// }

ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  useMaterial3: true,
  appBarTheme: const AppBarTheme(
    color: kPrimaryColor,
    iconTheme: IconThemeData(color: Colors.white),
  ),
  colorScheme:
      ColorScheme.fromSeed(seedColor: const Color.fromRGBO(205, 213, 255, 1.0)),
  textTheme: GoogleFonts.notoSansJpTextTheme(
    const TextTheme(
      displayLarge: TextStyle(
          fontSize: 96, fontWeight: FontWeight.w300, color: Colors.black),
      displayMedium: TextStyle(
          fontSize: 70, fontWeight: FontWeight.w400, color: Colors.black),
      displaySmall: TextStyle(
          fontSize: 44, fontWeight: FontWeight.w400, color: Colors.black),
      headlineLarge: TextStyle(
          fontSize: 33, fontWeight: FontWeight.w400, color: Colors.black),
      headlineMedium: TextStyle(
          fontSize: 25, fontWeight: FontWeight.w400, color: Colors.black),
      headlineSmall: TextStyle(
          fontSize: 14, fontWeight: FontWeight.w400, color: Colors.black),
      bodyLarge: TextStyle(
          fontSize: 18, fontWeight: FontWeight.w400, color: Colors.black87),
      bodyMedium: TextStyle(
          fontSize: 15, fontWeight: FontWeight.w400, color: Colors.black87),
      bodySmall: TextStyle(
          fontSize: 10, fontWeight: FontWeight.w400, color: Colors.black54),
      titleLarge: TextStyle(
          fontSize: 20, fontWeight: FontWeight.w500, color: Colors.black),
      labelLarge: TextStyle(
          fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white),
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
        textStyle: const TextStyle(
            fontSize: 24, fontWeight: FontWeight.bold, color: kPrimaryColor),
        alignment: Alignment.center,
        backgroundColor: kPrimaryContainerColor,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9))),
  ),
);
