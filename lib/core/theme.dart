import 'package:flutter/material.dart';
ThemeData buildDspTheme() => ThemeData(
 brightness: Brightness.dark, scaffoldBackgroundColor: const Color(0xFF090909),
 colorScheme: const ColorScheme.dark(primary: Color(0xFFE50914), secondary: Color(0xFFFF5252), surface: Color(0xFF181818)),
 appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF090909), elevation: 0),
 inputDecorationTheme: InputDecorationTheme(filled: true, fillColor: const Color(0xFF1D1D1D),
  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)),
 elevatedButtonTheme: ElevatedButtonThemeData(style: ElevatedButton.styleFrom(
  backgroundColor: const Color(0xFFE50914), foregroundColor: Colors.white, minimumSize: const Size.fromHeight(48))),
);
