import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/typography.dart';
import 'package:material_ui/material_ui.dart';

/// Builds the Material 3 theme for a brightness and language.
ThemeData buildTheme({required Brightness brightness, required bool tamil}) {
  final dark = brightness == Brightness.dark;
  final scheme = dark
      ? const ColorScheme(
          brightness: Brightness.dark,
          primary: Brand.saffronGold,
          onPrimary: Color(0xFF261A00),
          primaryContainer: Color(0xFF3A2C08),
          onPrimaryContainer: Color(0xFFFFDEA0),
          secondary: Brand.lotusPink,
          onSecondary: Color(0xFF3A0717),
          secondaryContainer: Color(0xFF4A1A2C),
          onSecondaryContainer: Color(0xFFFFD9E2),
          tertiary: Brand.celestialViolet,
          onTertiary: Colors.white,
          error: Brand.bad,
          onError: Color(0xFF3A0006),
          surface: Brand.nightBottom,
          onSurface: Brand.textHigh,
          onSurfaceVariant: Brand.textMuted,
          surfaceContainerHighest: Color(0xFF241F3D),
          surfaceContainerHigh: Color(0xFF1E1A35),
          surfaceContainer: Color(0xFF1A1630),
          surfaceContainerLow: Color(0xFF17142C),
          outline: Color(0x33FFFFFF),
          outlineVariant: Color(0x1AFFFFFF),
        )
      : const ColorScheme(
          brightness: Brightness.light,
          primary: Brand.maroon,
          onPrimary: Colors.white,
          primaryContainer: Color(0xFFF7D9D2),
          onPrimaryContainer: Color(0xFF3D0710),
          secondary: Brand.gold,
          onSecondary: Color(0xFF261A00),
          secondaryContainer: Color(0xFFF6E2B8),
          onSecondaryContainer: Color(0xFF2B1D00),
          tertiary: Color(0xFF5B4BC4),
          onTertiary: Colors.white,
          error: Brand.badLight,
          onError: Colors.white,
          surface: Brand.ivory,
          onSurface: Brand.ink,
          onSurfaceVariant: Brand.inkMuted,
          surfaceContainerHighest: Color(0xFFEDE3D3),
          surfaceContainerHigh: Color(0xFFF2E9DA),
          surfaceContainer: Color(0xFFF5EEE2),
          surfaceContainerLow: Color(0xFFF8F2E8),
          outline: Color(0x337A1F2B),
          outlineVariant: Color(0x1F7A1F2B),
        );
  final text = buildTextTheme(tamil: tamil, color: scheme.onSurface);
  final colors = dark ? AppColors.dark : AppColors.light;

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    textTheme: text,
    scaffoldBackgroundColor: Colors.transparent,
    canvasColor: scheme.surface,
    extensions: [colors],
    visualDensity: VisualDensity.standard,
    materialTapTargetSize: MaterialTapTargetSize.padded,
    splashFactory: InkSparkle.splashFactory,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      foregroundColor: scheme.onSurface,
      titleTextStyle: text.titleLarge,
    ),
    cardTheme: CardThemeData(
      color: colors.glass,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: Radii.cardRadius,
        side: BorderSide(color: colors.glassBorder),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(minTouchTarget, 52),
        shape: const RoundedRectangleBorder(borderRadius: Radii.buttonRadius),
        textStyle: text.labelLarge,
        padding: const EdgeInsets.symmetric(horizontal: Space.lg),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(minTouchTarget, 52),
        shape: const RoundedRectangleBorder(borderRadius: Radii.buttonRadius),
        side: BorderSide(color: scheme.primary.withValues(alpha: 0.6)),
        textStyle: text.labelLarge,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        minimumSize: const Size(minTouchTarget, minTouchTarget),
        textStyle: text.labelLarge,
      ),
    ),
    chipTheme: ChipThemeData(
      shape: const StadiumBorder(),
      side: BorderSide(color: colors.glassBorder),
      backgroundColor: colors.glass,
      labelStyle: text.labelMedium,
      padding: const EdgeInsets.symmetric(horizontal: Space.xs),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colors.glass,
      border: OutlineInputBorder(
        borderRadius: Radii.buttonRadius,
        borderSide: BorderSide(color: colors.glassBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: Radii.buttonRadius,
        borderSide: BorderSide(color: colors.glassBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: Radii.buttonRadius,
        borderSide: BorderSide(color: scheme.primary, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: Space.md,
        vertical: Space.md,
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: scheme.surfaceContainer,
      surfaceTintColor: Colors.transparent,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(Radii.card)),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: scheme.surfaceContainerHigh,
      surfaceTintColor: Colors.transparent,
      shape: const RoundedRectangleBorder(borderRadius: Radii.cardRadius),
    ),
    tabBarTheme: TabBarThemeData(
      labelStyle: text.labelLarge,
      unselectedLabelStyle: text.labelLarge,
      labelColor: scheme.primary,
      unselectedLabelColor: scheme.onSurfaceVariant,
      indicatorColor: scheme.primary,
      dividerColor: Colors.transparent,
      tabAlignment: TabAlignment.start,
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: const RoundedRectangleBorder(borderRadius: Radii.buttonRadius),
      backgroundColor: scheme.surfaceContainerHighest,
      contentTextStyle: text.bodyMedium,
    ),
    listTileTheme: ListTileThemeData(
      iconColor: scheme.primary,
      titleTextStyle: text.titleMedium,
      subtitleTextStyle: text.bodySmall?.copyWith(color: colors.textMuted),
      minTileHeight: minTouchTarget + 8,
    ),
    dividerTheme: DividerThemeData(color: colors.glassBorder, space: 1),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: scheme.primary,
      linearTrackColor: colors.glassBorder,
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: SegmentedButton.styleFrom(
        minimumSize: const Size(minTouchTarget, minTouchTarget),
        textStyle: text.labelMedium,
      ),
    ),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
        TargetPlatform.iOS: FadeForwardsPageTransitionsBuilder(),
      },
    ),
  );
}
