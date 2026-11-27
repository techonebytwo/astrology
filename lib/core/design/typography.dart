import 'package:material_ui/material_ui.dart';

/// Bundled font families (no runtime font downloads).
abstract final class Fonts {
  static const tamilSans = 'NotoSansTamil';
  static const tamilSerif = 'NotoSerifTamil';
  static const latin = 'Inter';
}

/// Type scale tokens. Tamil gets ~10 % extra line height because of its
/// tall vowel signs.
TextTheme buildTextTheme({required bool tamil, required Color color}) {
  final body = tamil ? Fonts.tamilSans : Fonts.latin;
  final heading = tamil ? Fonts.tamilSerif : Fonts.latin;
  final fallback = tamil ? const [Fonts.latin] : const [Fonts.tamilSans];
  final lh = tamil ? 1.1 : 1.0;

  TextStyle s(
    String family,
    double size,
    double height,
    FontWeight weight, [
    double letterSpacing = 0,
  ]) => TextStyle(
    fontFamily: family,
    fontFamilyFallback: fallback,
    fontSize: size,
    height: height * lh,
    fontWeight: weight,
    letterSpacing: letterSpacing,
    color: color,
  );

  return TextTheme(
    displayLarge: s(heading, 48, 1.12, FontWeight.w700, -0.5),
    displayMedium: s(heading, 40, 1.15, FontWeight.w700, -0.25),
    displaySmall: s(heading, 32, 1.2, FontWeight.w700),
    headlineLarge: s(heading, 28, 1.25, FontWeight.w700),
    headlineMedium: s(heading, 24, 1.3, FontWeight.w600),
    headlineSmall: s(heading, 20, 1.3, FontWeight.w600),
    titleLarge: s(heading, 18, 1.35, FontWeight.w600),
    titleMedium: s(body, 16, 1.4, FontWeight.w600),
    titleSmall: s(body, 14, 1.4, FontWeight.w600),
    bodyLarge: s(body, 16, 1.5, FontWeight.w400),
    bodyMedium: s(body, 14, 1.5, FontWeight.w400),
    bodySmall: s(body, 12, 1.45, FontWeight.w400),
    labelLarge: s(body, 14, 1.3, FontWeight.w600, 0.1),
    labelMedium: s(body, 12, 1.3, FontWeight.w600, 0.2),
    labelSmall: s(body, 11, 1.3, FontWeight.w500, 0.3),
  );
}
