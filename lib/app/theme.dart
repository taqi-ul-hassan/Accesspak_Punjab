import 'package:flutter/material.dart';

const green = Color(0xff126b50);
ThemeData accessPakTheme(bool dark) => ThemeData(
  useMaterial3: true,
  brightness: dark ? Brightness.dark : Brightness.light,
  colorScheme: ColorScheme.fromSeed(
    seedColor: green,
    brightness: dark ? Brightness.dark : Brightness.light,
  ),
  scaffoldBackgroundColor: dark
      ? const Color(0xff12291f)
      : const Color(0xfff4f6f8),
  appBarTheme: AppBarTheme(
    backgroundColor: dark ? const Color(0xff12291f) : const Color(0xfff4f6f8),
    centerTitle: false,
    titleTextStyle: TextStyle(
      color: dark ? const Color(0xffdcefe4) : const Color(0xff173b32),
      fontSize: 21,
      fontWeight: FontWeight.w800,
    ),
  ),
  cardTheme: CardThemeData(
    color: dark ? const Color(0xff203c30) : Colors.white,
    elevation: 0,
    margin: const EdgeInsets.symmetric(vertical: 8),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: dark ? const Color(0xff203c30) : Colors.white,
    contentPadding: const EdgeInsets.all(18),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    ),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      minimumSize: const Size(0, 52),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  ),
);
