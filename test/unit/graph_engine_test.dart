import 'package:flutter_test/flutter_test.dart';
import 'package:smartlab_ai/core/graph/graph_engine.dart';

void main() {
  group('GraphEngine', () {
    test('generate function points', () {
      final points = GraphEngine.generate((x) => x * x, 0, 10, points: 100);
      expect(points.isNotEmpty, true);
      expect(points.first.x, 0.0);
      expect(points.last.x, closeTo(10.0, 0.1));
    });

    test('SOA curve generation', () {
      final points = GraphEngine.soaCurve(100, 50, 150);
      expect(points.isNotEmpty, true);
    });

    test('thermal curve generation', () {
      final points = GraphEngine.thermalCurve(1.5, 62);
      expect(points.isNotEmpty, true);
    });
  });
}
