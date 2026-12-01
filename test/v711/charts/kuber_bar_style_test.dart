import 'dart:io';

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/shared/widgets/expressive_shapes.dart';
import 'package:kuber/shared/widgets/kuber_bar_style.dart';

void main() {
  test('radius table', () {
    expect(KuberBarStyle.radius(28), 4);
    expect(KuberBarStyle.radius(8), 2);
    expect(KuberBarStyle.radius(1), 0.25);
    expect(KuberBarStyle.radius(28, 2), lessThanOrEqualTo(1));
    expect(KuberBarStyle.radius(28, 0), 0);
    expect(KuberBarStyle.radius(0), 0);
    expect(KuberBarStyle.radius(-3, -3), 0);
  });

  test('outer column segment has equal top and bottom corners', () {
    const r = Rect.fromLTWH(0, 0, 28, 60);
    final k = KuberBarStyle.radius(28, 60);
    final rs = ExpressiveShapes.columnSegment(r,
        topJoint: false, bottomJoint: false, topRadius: k, axisRadius: k);
    expect(rs.tlRadius, rs.blRadius);
    expect(rs.trRadius, rs.brRadius);
    expect(rs.tlRadius.x, 4);
  });

  test('every BarChartRodData sets borderRadius via KuberBarStyle', () {
    for (final f in Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'))) {
      final s = f.readAsStringSync();
      var i = s.indexOf('BarChartRodData(');
      while (i >= 0) {
        // Skip the class's own definition style `class BarChartRodData(`.
        final end = s.indexOf('\n          ),', i);
        final chunk = s.substring(i, end < 0 ? s.length : end + 20);
        expect(chunk.contains('borderRadius: KuberBarStyle.'), isTrue,
            reason: f.path);
        i = s.indexOf('BarChartRodData(', i + 1);
      }
    }
  });

  test('audited bar painters use no literal radius', () {
    const files = [
      'lib/features/advanced_history/widgets/charts/ah_chart_bars.dart',
      'lib/shared/widgets/money_bar_chart.dart',
      'lib/features/advanced_analytics/widgets/aa_bar_chart.dart',
      'lib/features/dashboard/widgets/top_categories_card.dart',
    ];
    final literal = RegExp(r'Radius\.circular\(\s*\d');
    for (final p in files) {
      var s = File(p).readAsStringSync();
      // The selection column behind the bar is not a bar.
      s = s.replaceAll('kChartSelectionRadius', '');
      expect(literal.hasMatch(s), isFalse, reason: p);
    }
    expect(File('lib/shared/widgets/expressive_chart/chart_painter.dart')
        .readAsStringSync()
        .contains('ExpressiveShapes.axis'), isFalse);
  });
}
