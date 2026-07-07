import 'package:flutter/material.dart';

/// Central palette for the dark neon gamification theme.
abstract final class AppColors {
  // Background
  static const Color background = Color(0xFF0A0A12);
  static const Color backgroundElevated = Color(0xFF12121E);
  static const Color surface = Color(0xFF1A1A2E);

  // Neon accents
  static const Color neonPurple = Color(0xFFB24BF3);
  static const Color neonPurpleGlow = Color(0xFF7C3AED);
  static const Color neonCyan = Color(0xFF00F5FF);
  static const Color neonCyanGlow = Color(0xFF06B6D4);
  static const Color neonPink = Color(0xFFFF6BCE);

  // Glass
  static const Color glassFill = Color(0x1AFFFFFF);
  static const Color glassBorder = Color(0x33FFFFFF);
  static const Color glassHighlight = Color(0x14FFFFFF);

  // Text
  static const Color textPrimary = Color(0xFFF0F0F5);
  static const Color textSecondary = Color(0xFFB0B0C0);
  static const Color textMuted = Color(0xFF6B6B80);

  // Status
  static const Color success = Color(0xFF34D399);
  static const Color warning = Color(0xFFFBBF24);

  // Lamp states
  static const Color lampOff = Color(0xFF2A2A3E);
  static const Color lampDim = Color(0xFF4A3F6B);
  static const Color lampGlow = Color(0xFFFFD54F);
}
