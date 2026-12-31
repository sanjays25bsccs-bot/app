import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static const seed = Color(0xFF4F7257);
  static const forest = Color(0xFF254F32);
  static const sage = Color(0xFF8EA68D);
  static const moss = Color(0xFF6E8158);
  static const blossom = Color(0xFFE8BFC2);
  static const parchment = Color(0xFFF7F4EC);
  static const ink = Color(0xFF263128);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.light,
        ).copyWith(
          primary: forest,
          onPrimary: Colors.white,
          secondary: moss,
          onSecondary: Colors.white,
          tertiary: blossom,
          surface: parchment,
          onSurface: ink,
          surfaceContainerLowest: Colors.white,
          outline: const Color(0xFFCCD3C6),
        ),
        scaffoldBackgroundColor: parchment,
        textTheme: _textTheme(Brightness.light),
        fontFamily: null,
        cardTheme: CardThemeData(
          elevation: 0,
          color: Colors.white,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFFE8E6DC)),
          ),
        ),
        inputDecorationTheme: _inputTheme(Brightness.light),
        filledButtonTheme: _filledButtonTheme(forest),
        outlinedButtonTheme: _outlinedButtonTheme(forest),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: forest,
            textStyle: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          height: 72,
          backgroundColor: Colors.white,
          indicatorColor: const Color(0xFFDDE7D8),
          labelTextStyle: WidgetStateProperty.resolveWith(
            (states) => TextStyle(
              color: states.contains(WidgetState.selected) ? forest : const Color(0xFF70796E),
              fontWeight: states.contains(WidgetState.selected) ? FontWeight.w700 : FontWeight.w500,
              fontSize: 12,
            ),
          ),
        ),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.dark,
        ).copyWith(
          primary: const Color(0xFFADC3A5),
          onPrimary: const Color(0xFF17351F),
          secondary: const Color(0xFFC1CCB2),
          tertiary: const Color(0xFFE6C1C3),
          surface: const Color(0xFF192119),
          onSurface: const Color(0xFFE9EEE5),
          surfaceContainerLowest: const Color(0xFF111711),
          outline: const Color(0xFF596354),
        ),
        scaffoldBackgroundColor: const Color(0xFF192119),
        textTheme: _textTheme(Brightness.dark),
        fontFamily: null,
        cardTheme: CardThemeData(
          elevation: 0,
          color: const Color(0xFF232D23),
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFF394439)),
          ),
        ),
        inputDecorationTheme: _inputTheme(Brightness.dark),
        filledButtonTheme: _filledButtonTheme(const Color(0xFFADC3A5)),
        outlinedButtonTheme: _outlinedButtonTheme(const Color(0xFFADC3A5)),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: const Color(0xFFADC3A5),
            textStyle: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          height: 72,
          backgroundColor: const Color(0xFF111711),
          indicatorColor: const Color(0xFF394A38),
          labelTextStyle: WidgetStateProperty.resolveWith(
            (states) => TextStyle(
              color: states.contains(WidgetState.selected)
                  ? const Color(0xFFADC3A5)
                  : const Color(0xFFADB7A8),
              fontWeight: states.contains(WidgetState.selected) ? FontWeight.w700 : FontWeight.w500,
              fontSize: 12,
            ),
          ),
        ),
      );

  static TextTheme _textTheme(Brightness brightness) {
    final color = brightness == Brightness.light ? ink : const Color(0xFFE9EEE5);
    return TextTheme(
      displaySmall: TextStyle(fontSize: 36, height: 1.12, fontWeight: FontWeight.w800, color: color, letterSpacing: -1),
      headlineMedium: TextStyle(fontSize: 28, height: 1.18, fontWeight: FontWeight.w800, color: color, letterSpacing: -0.5),
      headlineSmall: TextStyle(fontSize: 24, height: 1.22, fontWeight: FontWeight.w800, color: color),
      titleLarge: TextStyle(fontSize: 20, height: 1.30, fontWeight: FontWeight.w700, color: color),
      titleMedium: TextStyle(fontSize: 16, height: 1.35, fontWeight: FontWeight.w700, color: color),
      bodyLarge: TextStyle(fontSize: 16, height: 1.50, fontWeight: FontWeight.w500, color: color),
      bodyMedium: TextStyle(fontSize: 14, height: 1.45, fontWeight: FontWeight.w500, color: color),
      labelLarge: const TextStyle(fontSize: 14, height: 1.20, fontWeight: FontWeight.w700, letterSpacing: 0.2),
    );
  }

  static InputDecorationThemeData _inputTheme(Brightness brightness) {
    final borderColor = brightness == Brightness.light
        ? const Color(0xFFCCD3C6)
        : const Color(0xFF596354);
    final fillColor = brightness == Brightness.light
        ? Colors.white
        : const Color(0xFF232D23);
    final labelColor = brightness == Brightness.light
        ? const Color(0xFF667064)
        : const Color(0xFFADB7A8);

    return InputDecorationThemeData(
      filled: true,
      fillColor: fillColor,
      labelStyle: TextStyle(color: labelColor, fontWeight: FontWeight.w600),
      hintStyle: TextStyle(color: labelColor),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: brightness == Brightness.light ? forest : const Color(0xFFADC3A5),
          width: 2,
        ),
      ),
    );
  }

  static FilledButtonThemeData _filledButtonTheme(Color color) {
    return FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: color,
        foregroundColor: color == forest ? Colors.white : const Color(0xFF17351F),
        minimumSize: const Size(96, 48),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(fontWeight: FontWeight.w700),
      ),
    );
  }

  static OutlinedButtonThemeData _outlinedButtonTheme(Color color) {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        minimumSize: const Size(96, 48),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        side: BorderSide(color: color),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(fontWeight: FontWeight.w700),
      ),
    );
  }
}
