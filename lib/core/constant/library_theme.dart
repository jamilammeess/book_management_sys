import 'package:flutter/material.dart';

class LibraryTheme {
  static const Color navy = Color(0xFF17324D);
  static const Color blue = Color(0xFF2D6F95);
  static const Color blueLight = Color(0xFFEAF3F7);
  static const Color gold = Color(0xFFD2A84A);
  static const Color cream = Color(0xFFF7F8F4);
  static const Color ink = Color(0xFF22303C);
  static const Color muted = Color(0xFF687681);
  static const Color border = Color(0xFFE1E7EA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1E2D38);
  static const Color backgroundDark = Color(0xFF111C24);
  static const Color textDark = Color(0xFFF2F5F6);
  static const Color mutedDark = Color(0xFFB8C4CC);
  static const Color success = Color(0xFF2E8B57);
  static const Color warning = Color(0xFFE79A23);
  static const Color error = Color(0xFFC94C4C);
  static const Color info = Color(0xFF477FA1);

  static const double pagePadding = 16;
  static const double pagePaddingWide = 24;
  static const double radiusSmall = 10;
  static const double radiusMedium = 16;
  static const double radiusLarge = 22;
  static const double fieldHeight = 52;
  static const double buttonHeight = 52;

  static ThemeData light() => _theme(
    brightness: Brightness.light,
    scaffold: cream,
    surfaceColor: surface,
    primaryText: ink,
    secondaryText: muted,
    borderColor: border,
  );

  static ThemeData dark() => _theme(
    brightness: Brightness.dark,
    scaffold: backgroundDark,
    surfaceColor: surfaceDark,
    primaryText: textDark,
    secondaryText: mutedDark,
    borderColor: mutedDark.withValues(alpha: 0.25),
  );

  static ThemeData _theme({
    required Brightness brightness,
    required Color scaffold,
    required Color surfaceColor,
    required Color primaryText,
    required Color secondaryText,
    required Color borderColor,
  }) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: navy,
      brightness: brightness,
      surface: surfaceColor,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffold,
      appBarTheme: AppBarTheme(
        backgroundColor: scaffold,
        foregroundColor: primaryText,
        elevation: 0,
        centerTitle: true,
        toolbarHeight: 64,
      ),
      cardTheme: CardThemeData(
        color: surfaceColor,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMedium),
          side: BorderSide(color: borderColor),
        ),
      ),
      inputDecorationTheme: _inputTheme(
        fill: surfaceColor,
        borderColor: borderColor,
      ),
      textTheme: TextTheme(
        headlineMedium: TextStyle(
          color: primaryText,
          fontWeight: FontWeight.w800,
          height: 1.2,
        ),
        headlineSmall: TextStyle(
          color: primaryText,
          fontWeight: FontWeight.w800,
          height: 1.25,
        ),
        titleLarge: TextStyle(color: primaryText, fontWeight: FontWeight.w800),
        titleMedium: TextStyle(color: primaryText, fontWeight: FontWeight.w700),
        bodyLarge: TextStyle(color: primaryText, height: 1.45),
        bodyMedium: TextStyle(color: primaryText, height: 1.45),
        bodySmall: TextStyle(color: secondaryText, height: 1.35),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(buttonHeight),
          backgroundColor: brightness == Brightness.dark ? blue : navy,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusMedium),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(buttonHeight),
          foregroundColor: primaryText,
          side: BorderSide(color: borderColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusMedium),
          ),
        ),
      ),
    );
  }

  static InputDecorationTheme _inputTheme({
    required Color fill,
    required Color borderColor,
  }) {
    return InputDecorationTheme(
      filled: true,
      fillColor: fill,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      constraints: const BoxConstraints(minHeight: fieldHeight),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMedium),
        borderSide: BorderSide(color: borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMedium),
        borderSide: BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMedium),
        borderSide: const BorderSide(color: blue, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMedium),
        borderSide: const BorderSide(color: error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMedium),
        borderSide: const BorderSide(color: error, width: 1.5),
      ),
    );
  }
}
