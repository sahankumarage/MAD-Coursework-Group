import 'package:flutter/material.dart';

class AppTheme {
  // Refined Health Palette
  static const Color healthPrimary = Color(0xFF10AC84); // Jungle Green - trustworthy, natural
  static const Color healthSecondary = Color(0xFF1DD1A1); // Wild Carribean Green - energetic
  
  static const Color healthBlue = Color(0xFF54a0ff); // Jitney Blue - calmness
  static const Color healthOrange = Color(0xFFff9f43); // Pastel Orange - nutrition
  static const Color healthRed = Color(0xFFff6b6b); // Pastel Red - heart/strength
  static const Color healthMint = Color(0xFF00d2d3); // Expansion Cyan - balance

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: healthPrimary,
        brightness: Brightness.light,
        primary: healthPrimary,
        secondary: healthSecondary,
        surface: Colors.grey[50]!, // Slightly off-white for depth
      ),
      scaffoldBackgroundColor: Colors.grey[100],
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent, // Modern transparent app bar
        scrolledUnderElevation: 0,
        titleTextStyle: TextStyle(color: Colors.black87, fontSize: 22, fontWeight: FontWeight.w700),
        iconTheme: IconThemeData(color: Colors.black87),
      ),
      cardTheme: CardThemeData(
        elevation: 4,
        shadowColor: Colors.black.withValues(alpha: 0.1), // Soft shadow
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), // More rounded
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: healthPrimary,
          foregroundColor: Colors.white,
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: healthSecondary,
        foregroundColor: Colors.white,
        elevation: 6,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: healthPrimary,
        brightness: Brightness.dark,
        primary: healthPrimary,
        surface: const Color(0xFF1E1E1E),
        background: const Color(0xFF121212),
      ),
      scaffoldBackgroundColor: const Color(0xFF121212),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shadowColor: Colors.white.withValues(alpha: 0.05),
        color: const Color(0xFF1E1E1E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: healthPrimary,
          foregroundColor: Colors.black,
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: healthSecondary, // Used healthSecondary instead of primarySpringGreen
        foregroundColor: Colors.black,
        elevation: 6,
      ),
    );
  }
}
