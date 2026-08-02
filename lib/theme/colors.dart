import 'package:flutter/material.dart';

/// Cyberpunk color palette for SmartLab AI Ultimate.
abstract class CyberColors {
  // Backgrounds
  static const Color bgDeep = Color(0xFF0A0A0F);
  static const Color bgSurface = Color(0xFF12121A);
  static const Color bgElevated = Color(0xFF1A1A28);
  static const Color bgCard = Color(0xFF141420);

  // Accents
  static const Color neonCyan = Color(0xFF00F0FF);
  static const Color neonMagenta = Color(0xFFFF00A0);
  static const Color neonGreen = Color(0xFF00FF88);
  static const Color neonOrange = Color(0xFFFF8800);
  static const Color neonPurple = Color(0xFFB829DD);
  static const Color neonYellow = Color(0xFFFFD700);

  // Text
  static const Color textPrimary = Color(0xFFE8E8F0);
  static const Color textSecondary = Color(0xFF8A8AA0);
  static const Color textMuted = Color(0xFF5A5A70);

  // Status
  static const Color success = Color(0xFF00FF88);
  static const Color warning = Color(0xFFFFD700);
  static const Color error = Color(0xFFFF3366);
  static const Color info = Color(0xFF00F0FF);

  // Borders & Dividers
  static const Color border = Color(0xFF2A2A3A);
  static const Color borderHighlight = Color(0xFF00F0FF);

  // Gradients
  static const LinearGradient gradientCyan = LinearGradient(
    colors: [Color(0xFF00F0FF), Color(0xFF0088FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient gradientMagenta = LinearGradient(
    colors: [Color(0xFFFF00A0), Color(0xFFFF3366)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient gradientDark = LinearGradient(
    colors: [Color(0xFF12121A), Color(0xFF0A0A0F)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
