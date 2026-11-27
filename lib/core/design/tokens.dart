import 'package:material_ui/material_ui.dart';

/// Spacing on a 4/8 grid.
abstract final class Space {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
}

/// Corner radii.
abstract final class Radii {
  static const double card = 24;
  static const double button = 16;
  static const double pill = 999;
  static const BorderRadius cardRadius = BorderRadius.all(
    Radius.circular(card),
  );
  static const BorderRadius buttonRadius = BorderRadius.all(
    Radius.circular(button),
  );
}

/// Motion tokens: soft fades and slide-ups (250–350 ms, easeOutCubic).
abstract final class Motion {
  static const Duration fast = Duration(milliseconds: 250);
  static const Duration medium = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 350);
  static const Curve curve = Curves.easeOutCubic;

  /// Whether animations should be skipped (system "reduce motion").
  static bool reduced(BuildContext context) =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false;
}

/// Minimum touch target.
const double minTouchTarget = 48;
