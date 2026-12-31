import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  // Warm cultural palette inspired by terracotta clay, saffron ochre,
  // parchment paper, and peacock teal.
  static const terracotta = Color(0xFFB84A27);
  static const saffron = Color(0xFFC88A2E);
  static const peacockTeal = Color(0xFF2D6A6A);

  static const _parchmentBg = Color(0xFFFAF3EA);
  static const _creamCard = Color(0xFFFFFDF9);
  static const _sandBorder = Color(0xFFE7D8C9);
  static const _warmInk = Color(0xFF2A1E18);

  static const _espressoBg = Color(0xFF1A1310);
  static const _walnutCard = Color(0xFF261C18);
  static const _umberBorder = Color(0xFF3D2F28);
  static const _linenInk = Color(0xFFF6ECE2);

  static const String _displayFontFamily = 'Georgia';
  static const List<String> _displayFontFallback = <String>[
    'Times New Roman',
    'serif',
  ];

  static TextTheme _buildTextTheme(TextTheme base, Color ink) {
    return base.copyWith(
      displaySmall: base.displaySmall?.copyWith(
        fontFamily: _displayFontFamily,
        fontFamilyFallback: _displayFontFallback,
        fontWeight: FontWeight.w700,
        color: ink,
      ),
      headlineSmall: base.headlineSmall?.copyWith(
        fontFamily: _displayFontFamily,
        fontFamilyFallback: _displayFontFallback,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
        color: ink,
      ),
      headlineMedium: base.headlineMedium?.copyWith(
        fontFamily: _displayFontFamily,
        fontFamilyFallback: _displayFontFallback,
        fontWeight: FontWeight.w700,
        color: ink,
      ),
      titleLarge: base.titleLarge?.copyWith(
        fontFamily: _displayFontFamily,
        fontFamilyFallback: _displayFontFallback,
        fontWeight: FontWeight.w700,
        color: ink,
      ),
      titleMedium: base.titleMedium?.copyWith(
        color: ink,
        letterSpacing: 0.1,
      ),
      bodyMedium: base.bodyMedium?.copyWith(
        height: 1.45,
        color: ink,
      ),
    );
  }

  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: terracotta,
      brightness: Brightness.light,
    ).copyWith(
      primary: terracotta,
      secondary: saffron,
      tertiary: peacockTeal,
      surface: _parchmentBg,
    );

    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: _parchmentBg,
    );

    return base.copyWith(
      textTheme: _buildTextTheme(base.textTheme, _warmInk),
      focusColor: terracotta.withValues(alpha: 0.16),
      materialTapTargetSize: MaterialTapTargetSize.padded,
      inputDecorationTheme: InputDecorationTheme(
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: terracotta, width: 2),
        ),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        backgroundColor: _parchmentBg,
        foregroundColor: _warmInk,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: _creamCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: _sandBorder),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        side: const BorderSide(color: _sandBorder),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: _creamCard,
        indicatorColor: terracotta.withValues(alpha: 0.16),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: _creamCard,
        indicatorColor: terracotta.withValues(alpha: 0.16),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  static ThemeData get dark {
    final scheme = ColorScheme.fromSeed(
      seedColor: terracotta,
      brightness: Brightness.dark,
    ).copyWith(
      secondary: saffron,
      tertiary: peacockTeal,
      surface: _espressoBg,
    );

    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: _espressoBg,
    );

    return base.copyWith(
      textTheme: _buildTextTheme(base.textTheme, _linenInk),
      focusColor: saffron.withValues(alpha: 0.24),
      materialTapTargetSize: MaterialTapTargetSize.padded,
      inputDecorationTheme: InputDecorationTheme(
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: saffron, width: 2),
        ),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        backgroundColor: _espressoBg,
        foregroundColor: _linenInk,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: _walnutCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: _umberBorder),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        side: const BorderSide(color: _umberBorder),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: _walnutCard,
        indicatorColor: saffron.withValues(alpha: 0.24),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: _walnutCard,
        indicatorColor: saffron.withValues(alpha: 0.24),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}
