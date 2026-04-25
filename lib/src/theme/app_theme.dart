import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const _atelierGold = Color(0xFFF2CA50);
  static const _atelierGoldDeep = Color(0xFFD4AF37);
  static const _obsidian = Color(0xFF0E0E0E);
  static const _surface = Color(0xFF131313);
  static const _surfaceContainer = Color(0xFF201F1F);
  static const _outlineVariant = Color(0xFF4D4635);
  static const _onSurface = Color(0xFFE5E2E1);
  static const _onSurfaceVariant = Color(0xFFD0C5AF);

  static ThemeData light() {
    // Not used in Phase 1 (ATELIER is dark by default), but kept for completeness.
    final scheme = ColorScheme.fromSeed(seedColor: _atelierGold, brightness: Brightness.light);
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      textTheme: GoogleFonts.interTextTheme(),
    );
  }

  static ThemeData dark() {
    final scheme = const ColorScheme(
      brightness: Brightness.dark,
      primary: _atelierGold,
      onPrimary: Color(0xFF3C2F00),
      primaryContainer: _atelierGoldDeep,
      onPrimaryContainer: Color(0xFF554300),
      secondary: Color(0xFFDAC58D),
      onSecondary: Color(0xFF3C2F05),
      secondaryContainer: Color(0xFF544519),
      onSecondaryContainer: Color(0xFFC8B37D),
      tertiary: Color(0xFFBFCDFF),
      onTertiary: Color(0xFF082B72),
      tertiaryContainer: Color(0xFF97B0FF),
      onTertiaryContainer: Color(0xFF254188),
      error: Color(0xFFFFB4AB),
      onError: Color(0xFF690005),
      errorContainer: Color(0xFF93000A),
      onErrorContainer: Color(0xFFFFDAD6),
      surface: _surface,
      onSurface: _onSurface,
      surfaceContainerHighest: Color(0xFF353534),
      onSurfaceVariant: _onSurfaceVariant,
      outline: Color(0xFF99907C),
      outlineVariant: _outlineVariant,
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: _onSurface,
      onInverseSurface: Color(0xFF313030),
      inversePrimary: Color(0xFF735C00),
    );

    final baseText = GoogleFonts.interTextTheme().apply(
      bodyColor: scheme.onSurface,
      displayColor: scheme.onSurface,
    );

    final textTheme = baseText.copyWith(
      headlineLarge: GoogleFonts.tenorSans(textStyle: baseText.headlineLarge),
      headlineMedium: GoogleFonts.tenorSans(textStyle: baseText.headlineMedium),
      headlineSmall: GoogleFonts.tenorSans(textStyle: baseText.headlineSmall),
      titleLarge: GoogleFonts.tenorSans(textStyle: baseText.titleLarge),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: _obsidian,
      canvasColor: _obsidian,
      textTheme: textTheme,
      splashFactory: InkSparkle.splashFactory,
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.windows: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.linux: FadeUpwardsPageTransitionsBuilder(),
        },
      ),
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: Colors.transparent,
        foregroundColor: scheme.onSurface,
        elevation: 0,
      ),
      dividerTheme: DividerThemeData(color: scheme.outlineVariant.withValues(alpha: 0.35)),
      cardTheme: CardThemeData(
        color: _surfaceContainer,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}

