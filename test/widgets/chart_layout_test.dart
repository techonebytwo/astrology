import 'package:flutter_test/flutter_test.dart';
import 'package:jathagam/core/data/app_settings.dart';
import 'package:jathagam/features/jathagam/chart/chart_layouts.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const size = Size(400, 400);
  for (final style in ChartStyle.values) {
    test('$style has 12 distinct, non-overlapping regions', () {
      final regions = ChartLayouts.regions(style, size, 4);
      expect(regions.length, 12);
      expect(regions.map((r) => r.rasi).toSet().length, 12);
      for (final r in regions) {
        final c = r.anchor.center;
        expect(r.path.contains(c), isTrue, reason: '$style rasi ${r.rasi}');
        final hits = regions.where((o) => o.path.contains(c)).length;
        expect(hits, 1, reason: 'anchor of ${r.rasi} hits $hits regions');
      }
    });
  }

  test('South Indian fixed signs', () {
    final regions = ChartLayouts.regions(ChartStyle.south, size, 0);
    int at(double x, double y) =>
        regions.firstWhere((r) => r.path.contains(Offset(x, y))).rasi;
    expect(at(50, 50), 11); // Meenam top-left
    expect(at(150, 50), 0); // Mesham
    expect(at(350, 150), 3); // Kadagam right column
    expect(at(350, 350), 5); // Kanni bottom-right
    expect(at(50, 350), 8); // Dhanusu bottom-left
    expect(at(50, 150), 10); // Kumbam left column
  });

  test('North Indian puts the Lagnam in the top diamond', () {
    final regions = ChartLayouts.regions(ChartStyle.north, size, 7);
    final top = regions.firstWhere(
      (r) => r.path.contains(const Offset(200, 100)),
    );
    expect(top.rasi, 7);
    final house2 = regions.firstWhere(
      (r) => r.path.contains(const Offset(100, 20)),
    );
    expect(house2.rasi, 8);
  });

  test('East Indian puts Mesham at top-middle, counter-clockwise', () {
    final regions = ChartLayouts.regions(ChartStyle.east, size, 0);
    int at(double x, double y) =>
        regions.firstWhere((r) => r.path.contains(Offset(x, y))).rasi;
    expect(at(200, 60), 0);
    expect(at(110, 20), 1);
    expect(at(20, 110), 2);
    expect(at(60, 200), 3);
    expect(at(200, 340), 6);
    expect(at(340, 200), 9);
  });
}
