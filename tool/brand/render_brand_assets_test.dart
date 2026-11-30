// Renders the original app icon and splash artwork from the code-drawn logo.
//
// Run: flutter test tool/brand/render_brand_assets_test.dart
// Then: dart run flutter_launcher_icons && dart run flutter_native_splash:create
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/widgets/app_logo.dart';
import 'package:material_ui/material_ui.dart';

Future<void> _render(
  WidgetTester tester,
  Widget child,
  String path, {
  double size = 1024,
}) async {
  final key = GlobalKey();
  await tester.binding.setSurfaceSize(Size(size, size));
  await tester.pumpWidget(
    Directionality(
      textDirection: TextDirection.ltr,
      child: Center(
        child: RepaintBoundary(
          key: key,
          child: SizedBox.square(dimension: size, child: child),
        ),
      ),
    ),
  );
  await tester.runAsync(() async {
    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage();
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File(path)
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

Widget _background(List<Color> colors) => DecoratedBox(
  decoration: BoxDecoration(
    gradient: RadialGradient(
      center: const Alignment(0, -0.2),
      radius: 0.9,
      colors: colors,
    ),
  ),
);

void main() {
  testWidgets('render brand assets', (tester) async {
    const night = [Color(0xFF2A2350), Brand.nightTop];
    const dev = [Color(0xFF5B4BC4), Color(0xFF1E1846)];
    // Full-bleed icon (iOS, legacy Android).
    await _render(
      tester,
      Stack(
        fit: StackFit.expand,
        children: [
          _background(night),
          const Center(child: AppLogo(size: 760)),
        ],
      ),
      'assets/branding/icon.png',
    );
    await _render(
      tester,
      Stack(
        fit: StackFit.expand,
        children: [
          _background(dev),
          const Center(child: AppLogo(size: 760)),
        ],
      ),
      'assets/branding/icon_dev.png',
    );
    // Adaptive icon foreground: keep the artwork inside the 66 % safe zone.
    await _render(
      tester,
      const Center(child: AppLogo(size: 600)),
      'assets/branding/icon_foreground.png',
    );
    await _render(
      tester,
      const Center(child: AppLogo(size: 560)),
      'assets/branding/splash.png',
      size: 768,
    );
  });
}
