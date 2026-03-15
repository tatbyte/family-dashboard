// app_theme.dart
// Shared dark theme tokens and typography helpers for the dashboard UI.

import 'package:flutter/material.dart';

class AppTheme {
  const AppTheme._();

  static const Color background = Color(0xFF0D1117);
  static const Color surface = Color(0xFF161B22);
  static const Color surfaceAlt = Color(0xFF0F141B);
  static const Color border = Color(0xFF2D333B);
  static const Color textPrimary = Color(0xFFE6EDF3);
  static const Color textSecondary = Color(0xFF8B949E);
  static const Color blueAccent = Color(0xFF58A6FF);
  static const Color greenAccent = Color(0xFF3FB950);
  static const Color amberAccent = Color(0xFFD29922);
  static const Color tealAccent = Color(0xFF39C5CF);

  static ThemeData dark() {
    final TextTheme baseTextTheme = Typography.material2021(
      platform: TargetPlatform.android,
    ).white;

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.dark(
        primary: blueAccent,
        secondary: tealAccent,
        surface: surface,
        onSurface: textPrimary,
        error: Color(0xFFFF7B72),
      ),
      textTheme: baseTextTheme.copyWith(
        headlineSmall: baseTextTheme.headlineSmall?.copyWith(
          color: textPrimary,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.4,
        ),
        titleLarge: baseTextTheme.titleLarge?.copyWith(
          color: textPrimary,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
        ),
        titleMedium: baseTextTheme.titleMedium?.copyWith(
          color: textPrimary,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: baseTextTheme.bodyLarge?.copyWith(
          color: textPrimary,
          height: 1.4,
        ),
        bodyMedium: baseTextTheme.bodyMedium?.copyWith(
          color: textSecondary,
          height: 1.4,
        ),
        labelLarge: baseTextTheme.labelLarge?.copyWith(
          color: textPrimary,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
        ),
        labelMedium: baseTextTheme.labelMedium?.copyWith(
          color: textSecondary,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.8,
        ),
        labelSmall: baseTextTheme.labelSmall?.copyWith(
          color: textSecondary,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.3,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        foregroundColor: textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      cardColor: surface,
      dividerColor: border,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: blueAccent,
      ),
    );
  }

  static TextStyle monospace({
    Color color = textPrimary,
    double fontSize = 13,
    FontWeight fontWeight = FontWeight.w600,
    double letterSpacing = 0.4,
  }) {
    return TextStyle(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      fontFamily: 'monospace',
    );
  }
}
