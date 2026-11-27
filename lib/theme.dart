import 'package:flutter/material.dart';

class AppTheme {
  static const Color accent = Color(0xFFFFD48F);
  static const Color accentDeep = Color(0xFF8A5A00);
  static const Color ink = Color(0xFF3B2A12);
  static const Color cream = Color(0xFFFFF7EA);

  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: accent,
      brightness: Brightness.light,
    ).copyWith(
      primary: accentDeep,
      onPrimary: Colors.white,
      primaryContainer: accent,
      onPrimaryContainer: ink,
      secondaryContainer: accent,
      onSecondaryContainer: ink,
      surface: Colors.white,
      onSurface: ink,
      surfaceContainerHighest: cream,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: Colors.white,
      textTheme: Typography.blackMountainView.apply(
        bodyColor: ink,
        displayColor: ink,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        elevation: 8,
        shadowColor: accent,
        surfaceTintColor: Colors.transparent,
        indicatorColor: accent,
        height: 72,
        labelTextStyle: WidgetStatePropertyAll(
          const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(color: accent.withValues(alpha: 0.7)),
        ),
      ),
    );
  }
}
