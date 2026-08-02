import 'package:flutter_test/flutter_test.dart';
import 'package:smartlab_ai/core/math/math_engine.dart';

void main() {
  group('MathEngine', () {
    test('evaluate simple expression', () {
      final engine = MathEngine();
      expect(engine.evaluate('2 + 2'), 4.0);
      expect(engine.evaluate('10 * 5'), 50.0);
    });

    test('solve quadratic equation', () {
      final roots = MathEngine.solveQuadratic(1, -5, 6);
      expect(roots.length, 2);
      expect(roots.contains(2.0), true);
      expect(roots.contains(3.0), true);
    });

    test('Newton-Raphson root finding', () {
      final root = MathEngine.newtonRaphson(
        (x) => x * x - 4,
        (x) => 2 * x,
        3.0,
      );
      expect(root, closeTo(2.0, 0.001));
    });
  });

  group('Complex', () {
    test('magnitude and phase', () {
      final c = Complex(3, 4);
      expect(c.magnitude, 5.0);
      expect(c.phase, closeTo(0.9273, 0.001));
    });

    test('complex arithmetic', () {
      final a = Complex(1, 2);
      final b = Complex(3, 4);
      final sum = a + b;
      expect(sum.real, 4.0);
      expect(sum.imag, 6.0);
    });
  });
}
