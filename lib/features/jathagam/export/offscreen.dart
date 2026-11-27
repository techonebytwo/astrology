import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

/// Renders [child] off-screen at [logicalSize] and returns PNG bytes.
///
/// Theme, localisation and media query of [context] are carried over, so
/// fonts (including Tamil shaping by Flutter's text engine) render exactly
/// as in the app.
Future<Uint8List> renderWidgetToPng(
  BuildContext context,
  Widget child, {
  required Size logicalSize,
  double pixelRatio = 3,
}) async {
  final view = View.of(context);
  final wrapped = InheritedTheme.captureAll(
    context,
    Localizations.override(
      context: context,
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(
          size: logicalSize,
          textScaler: TextScaler.noScaling,
          disableAnimations: true,
        ),
        child: Directionality(
          textDirection: Directionality.of(context),
          child: Material(type: MaterialType.transparency, child: child),
        ),
      ),
    ),
  );

  final boundary = RenderRepaintBoundary();
  final renderView = RenderView(
    view: view,
    child: RenderPositionedBox(child: boundary),
    configuration: ViewConfiguration(
      logicalConstraints: BoxConstraints.tight(logicalSize),
    ),
  );
  final pipeline = PipelineOwner()..rootNode = renderView;
  renderView.prepareInitialFrame();
  final buildOwner = BuildOwner(focusManager: FocusManager());
  final root = RenderObjectToWidgetAdapter<RenderBox>(
    container: boundary,
    child: wrapped,
  ).attachToRenderTree(buildOwner);
  buildOwner
    ..buildScope(root)
    ..finalizeTree();
  pipeline
    ..flushLayout()
    ..flushCompositingBits()
    ..flushPaint();
  final image = await boundary.toImage(pixelRatio: pixelRatio);
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  // Tear down the temporary tree.
  buildOwner
    ..buildScope(root, () {})
    ..finalizeTree();
  return data!.buffer.asUint8List();
}
