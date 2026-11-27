import 'package:material_ui/material_ui.dart';

/// Brand palette ("cosmic temple": night sky + temple gold).
abstract final class Brand {
  // Dark
  static const nightTop = Color(0xFF0B0B1A);
  static const nightBottom = Color(0xFF15122B);
  static const saffronGold = Color(0xFFF5B942);
  static const lotusPink = Color(0xFFE86A92);
  static const celestialViolet = Color(0xFF7C6CF2);
  static const textHigh = Color(0xFFF4F1FA);
  static const textMuted = Color(0xFFA9A3C2);

  // Light
  static const ivory = Color(0xFFFBF7EF);
  static const maroon = Color(0xFF7A1F2B);
  static const gold = Color(0xFFC8922A);
  static const ink = Color(0xFF241A1C);
  static const inkMuted = Color(0xFF5E5155);

  // Status
  static const good = Color(0xFF4CC38A);
  static const goodLight = Color(0xFF1E7A4E);
  static const medium = Color(0xFFF5B942);
  static const mediumLight = Color(0xFF8A5A00);
  static const bad = Color(0xFFFF7A85);
  static const badLight = Color(0xFFB3261E);
}

/// App-specific colours not covered by [ColorScheme].
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.backgroundTop,
    required this.backgroundBottom,
    required this.glass,
    required this.glassBorder,
    required this.chartLine,
    required this.chartGlow,
    required this.textMuted,
    required this.good,
    required this.medium,
    required this.bad,
    required this.star,
  });

  static const dark = AppColors(
    backgroundTop: Brand.nightTop,
    backgroundBottom: Brand.nightBottom,
    glass: Color(0x12FFFFFF), // ~7 %
    glassBorder: Color(0x1AFFFFFF), // 10 %
    chartLine: Brand.saffronGold,
    chartGlow: Color(0x66F5B942),
    textMuted: Brand.textMuted,
    good: Brand.good,
    medium: Brand.medium,
    bad: Brand.bad,
    star: Color(0xFFFFF4D6),
  );

  static const light = AppColors(
    backgroundTop: Brand.ivory,
    backgroundBottom: Color(0xFFF4ECDD),
    glass: Color(0xB3FFFFFF),
    glassBorder: Color(0x1F7A1F2B),
    chartLine: Brand.maroon,
    chartGlow: Color(0x40C8922A),
    textMuted: Brand.inkMuted,
    good: Brand.goodLight,
    medium: Brand.mediumLight,
    bad: Brand.badLight,
    star: Color(0x55C8922A),
  );

  final Color backgroundTop;
  final Color backgroundBottom;
  final Color glass;
  final Color glassBorder;
  final Color chartLine;
  final Color chartGlow;
  final Color textMuted;
  final Color good;
  final Color medium;
  final Color bad;
  final Color star;

  static AppColors of(BuildContext context) =>
      Theme.of(context).extension<AppColors>() ?? dark;

  @override
  AppColors copyWith({
    Color? backgroundTop,
    Color? backgroundBottom,
    Color? glass,
    Color? glassBorder,
    Color? chartLine,
    Color? chartGlow,
    Color? textMuted,
    Color? good,
    Color? medium,
    Color? bad,
    Color? star,
  }) => AppColors(
    backgroundTop: backgroundTop ?? this.backgroundTop,
    backgroundBottom: backgroundBottom ?? this.backgroundBottom,
    glass: glass ?? this.glass,
    glassBorder: glassBorder ?? this.glassBorder,
    chartLine: chartLine ?? this.chartLine,
    chartGlow: chartGlow ?? this.chartGlow,
    textMuted: textMuted ?? this.textMuted,
    good: good ?? this.good,
    medium: medium ?? this.medium,
    bad: bad ?? this.bad,
    star: star ?? this.star,
  );

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other == null) return this;
    return AppColors(
      backgroundTop: Color.lerp(backgroundTop, other.backgroundTop, t)!,
      backgroundBottom: Color.lerp(
        backgroundBottom,
        other.backgroundBottom,
        t,
      )!,
      glass: Color.lerp(glass, other.glass, t)!,
      glassBorder: Color.lerp(glassBorder, other.glassBorder, t)!,
      chartLine: Color.lerp(chartLine, other.chartLine, t)!,
      chartGlow: Color.lerp(chartGlow, other.chartGlow, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      good: Color.lerp(good, other.good, t)!,
      medium: Color.lerp(medium, other.medium, t)!,
      bad: Color.lerp(bad, other.bad, t)!,
      star: Color.lerp(star, other.star, t)!,
    );
  }
}
