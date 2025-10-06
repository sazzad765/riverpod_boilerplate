import 'package:flutter/material.dart';

class AppColors {
  // Brand colors
  static const Color primary = Color(0xFF0D47A1); // Deep Blue
  static const Color secondary = Color(0xFF00A99D); // Teal/Green Accent
  static const Color accent = Color(
    0xFFFF6F61,
  ); // Coral Accent (for highlights)

  // Backgrounds
  static const Color background = Color(0xFFF6F6F6); // Light background
  static const Color darkBackground = Color(0xFF1E1E1E); // Dark mode background

  // Text colors
  static const Color textPrimary = Color(0xFF212121); // Almost black
  static const Color textSecondary = Color(0xFF616161); // Grey for subtitles
  static const Color textLight = Color(0xFFFAFAFA); // White text on dark bg

  // Surfaces
  static const Color card = Color(0xFFFFFFFF); // White card background
  static const Color darkCard = Color(0xFF2C2C2C); // Dark mode card

  // Utility
  static const Color divider = Color(0xFFDDDDDD);
  static const Color outline = Color(0xFF9E9E9E);
  static const Color error = Color(0xFFE53935); // Red with slight softness
  static const Color success = Color(0xFF43A047); // Green
  static const Color warning = Color(0xFFC5A140); // Green

  // Special actions
  static const Color red = Color(0xFFEF3A3A);
  static const Color darkRed = Color(0xFFA60437);
  static const Color checkIn = secondary;
  static const Color checkOut = primary;
  static const Color deepPurple = Color(0xFF682DA8);

  // Gradients
  static const List<Color> appGradient = [
    Color(0xFFF6F1F1),
    Color(0xFFE3EEFF),
    Color(0xFFE7E9FF),
  ];
  static const List<Color> gradientPrimary = [primary, deepPurple];

  static const List<Color> gradientSecondary = [red, darkRed];
  static const List<Color> gradientBooking = [
    Color(0xFF64D365),
    Color(0xFF157516),
  ];

  static const List<Color> gradientTime = [deepPurple, darkRed];

  static const List<LinearGradient> gradients = [
    LinearGradient(
      colors: [Color(0xFF1976D2), primary], // Deep Blue to Lighter Blue
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    LinearGradient(
      colors: [secondary, Color(0xFF0C8378)], // Teal to Lighter Teal
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    LinearGradient(
      colors: [Color(0xFFFF8A65), accent], // Coral to Lighter Coral
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    LinearGradient(
      colors: [Color(0xFF925ED5), Color(0xFF682DA8)],
      // Deep Purple to Lighter Purple
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    LinearGradient(
      colors: [Color(0xFF546E7A), Color(0xFF37474F)], // Blue Grey
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  ];
}
