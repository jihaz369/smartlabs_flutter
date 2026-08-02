import 'package:flutter/material.dart';
import 'colors.dart';

/// Typography system for SmartLab AI Ultimate.
abstract class CyberTypography {
  static const String fontFamily = 'JetBrainsMono';

  static TextStyle displayLarge = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 48,
    fontWeight: FontWeight.bold,
    color: CyberColors.textPrimary,
    letterSpacing: -1.5,
  );

  static TextStyle displayMedium = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 36,
    fontWeight: FontWeight.bold,
    color: CyberColors.textPrimary,
    letterSpacing: -1.0,
  );

  static TextStyle headlineLarge = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: CyberColors.textPrimary,
    letterSpacing: -0.5,
  );

  static TextStyle headlineMedium = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: CyberColors.textPrimary,
  );

  static TextStyle titleLarge = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: CyberColors.textPrimary,
  );

  static TextStyle titleMedium = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: CyberColors.textPrimary,
  );

  static TextStyle bodyLarge = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: CyberColors.textSecondary,
    height: 1.5,
  );

  static TextStyle bodyMedium = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: CyberColors.textSecondary,
    height: 1.4,
  );

  static TextStyle labelLarge = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: CyberColors.neonCyan,
    letterSpacing: 0.5,
  );

  static TextStyle labelMedium = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: CyberColors.textMuted,
    letterSpacing: 0.5,
  );

  static TextStyle valueDisplay = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: CyberColors.neonCyan,
  );

  static TextStyle unitStyle = const TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: CyberColors.textMuted,
  );
}
