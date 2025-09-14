import 'package:flutter/material.dart';

class AppColors {
  // Brand colors
  static const Color primary = Color(0xFF0D47A1); // Deep Blue
  static const Color secondary = Color(0xFF00A99D); // Teal/Green Accent
  static const Color accent = Color(0xFFFF6F61); // Coral Accent (for highlights)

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

  // Special actions
  static const Color checkIn = secondary;
  static const Color checkOut = primary;

  // Gradients
  static const List<Color> gradientPrimary = [
    primary,
    Color(0xFF682DA8), // Deep Purple
  ];

  static const List<Color> gradientSecondary = [
    secondary,
    Color(0xFF26C6DA), // Cyan variant
  ];
}
