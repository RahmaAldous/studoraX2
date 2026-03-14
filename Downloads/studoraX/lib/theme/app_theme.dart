import 'package:flutter/material.dart';

class AppTheme {
  // Primary Palette
  static const Color primaryGreen = Color(0xFF1B4332);
  static const Color accentGreen = Color(0xFF40916C);
  static const Color softMint = Color.fromARGB(255, 89, 152, 120);
  static const Color paleGreen = Color.fromARGB(255, 18, 61, 33);
  static const Color darkGreen = Color(0xFF081C15);
  static const Color foggyWhite = Color.fromARGB(204, 13, 95, 36);
  static const Color backgroundColor = Color(0xFF09120C);

  // Status Colors
  static const Color statusGreen = Color(0xFF2D6A4F);
  static const Color statusOrange = Color(0xFFD08C60);
  static const Color statusRed = Color(0xFF9B2226);

  static final BoxDecoration fogGradient = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        accentGreen.withValues(alpha: 0.08), // Darker accent
        darkGreen.withValues(alpha: 0.98),  // Very deep green
        backgroundColor,
      ],
      stops: const [0.0, 0.7, 1.0], // Sharper transition for wavy feel
    ),
  );

  static final BoxDecoration glassCardDecoration = BoxDecoration(
    borderRadius: BorderRadius.circular(24),
    color: Colors.white.withValues(alpha: 0.04), // Even more subtle
    border: Border.all(color: Colors.white.withValues(alpha: 0.12), width: 1.2),
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Colors.white.withValues(alpha: 0.08), // Light highlight
        Colors.transparent,                   // Sophisticated fade
      ],
    ),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.5),
        blurRadius: 25,
        spreadRadius: -8,
        offset: const Offset(0, 12),
      ),
    ],
  );

  static final ThemeData themeData = ThemeData(
    scaffoldBackgroundColor: backgroundColor,
    primaryColor: primaryGreen,
    colorScheme: const ColorScheme.dark(
      primary: accentGreen,
      secondary: softMint,
      surface: Color(0xFF122118),
    ),
  );
}
