import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'colors.dart';
import 'typography.dart';

/// Cyberpunk Material 3 theme for SmartLab AI Ultimate.
class CyberTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: CyberColors.neonCyan,
        onPrimary: CyberColors.bgDeep,
        secondary: CyberColors.neonMagenta,
        onSecondary: CyberColors.bgDeep,
        tertiary: CyberColors.neonGreen,
        onTertiary: CyberColors.bgDeep,
        surface: CyberColors.bgSurface,
        onSurface: CyberColors.textPrimary,
        surfaceContainerHighest: CyberColors.bgElevated,
        onSurfaceVariant: CyberColors.textSecondary,
        error: CyberColors.error,
        onError: Colors.white,
        outline: CyberColors.border,
        shadow: Colors.black,
      ),
      scaffoldBackgroundColor: CyberColors.bgDeep,
      cardTheme: CardTheme(
        color: CyberColors.bgCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: CyberColors.border, width: 1),
        ),
        margin: const EdgeInsets.all(8),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: CyberColors.bgSurface.withOpacity(0.8),
        foregroundColor: CyberColors.textPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: CyberTypography.headlineMedium,
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: CyberColors.bgSurface,
        selectedItemColor: CyberColors.neonCyan,
        unselectedItemColor: CyberColors.textMuted,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: CyberColors.neonCyan,
        foregroundColor: CyberColors.bgDeep,
        elevation: 4,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: CyberColors.bgElevated,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: CyberColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: CyberColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: CyberColors.neonCyan, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: CyberColors.error),
        ),
        labelStyle: CyberTypography.labelMedium,
        hintStyle: CyberTypography.bodyMedium.copyWith(color: CyberColors.textMuted),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: CyberColors.neonCyan,
          foregroundColor: CyberColors.bgDeep,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: CyberTypography.titleMedium.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: CyberColors.neonCyan,
          side: const BorderSide(color: CyberColors.neonCyan, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: CyberTypography.titleMedium,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: CyberColors.neonCyan,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          textStyle: CyberTypography.labelLarge,
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: CyberColors.border,
        thickness: 1,
        space: 1,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: CyberColors.bgElevated,
        selectedColor: CyberColors.neonCyan.withOpacity(0.2),
        labelStyle: CyberTypography.labelMedium,
        secondaryLabelStyle: CyberTypography.labelMedium.copyWith(color: CyberColors.neonCyan),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        side: const BorderSide(color: CyberColors.border),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: CyberColors.bgElevated,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: CyberColors.border),
        ),
        textStyle: CyberTypography.bodyMedium,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: CyberColors.bgElevated,
        contentTextStyle: CyberTypography.bodyMedium,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        behavior: SnackBarBehavior.floating,
      ),
      dialogTheme: DialogTheme(
        backgroundColor: CyberColors.bgSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        titleTextStyle: CyberTypography.headlineMedium,
        contentTextStyle: CyberTypography.bodyLarge,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: CyberColors.bgSurface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
      ),
      textTheme: TextTheme(
        displayLarge: CyberTypography.displayLarge,
        displayMedium: CyberTypography.displayMedium,
        headlineLarge: CyberTypography.headlineLarge,
        headlineMedium: CyberTypography.headlineMedium,
        titleLarge: CyberTypography.titleLarge,
        titleMedium: CyberTypography.titleMedium,
        bodyLarge: CyberTypography.bodyLarge,
        bodyMedium: CyberTypography.bodyMedium,
        labelLarge: CyberTypography.labelLarge,
        labelMedium: CyberTypography.labelMedium,
      ),
    );
  }

  static ThemeData get lightTheme {
    // Light theme is a subtle inversion for outdoor/bright environments
    return darkTheme.copyWith(
      brightness: Brightness.light,
      scaffoldBackgroundColor: const Color(0xFFF0F0F5),
      cardTheme: darkTheme.cardTheme.copyWith(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFFE0E0E8), width: 1),
        ),
      ),
    );
  }
}
