import 'dart:math';
import 'package:math_expressions/math_expressions.dart';

/// Advanced math engine for electronic calculations.
class MathEngine {
  final Parser _parser = Parser();
  final ContextModel _context = ContextModel();

  double evaluate(String expression) {
    try {
      final exp = _parser.parse(expression);
      return exp.evaluate(EvaluationType.REAL, _context);
    } catch (e) {
      return double.nan;
    }
  }

  /// Solve quadratic equation: ax² + bx + c = 0
  static List<double> solveQuadratic(double a, double b, double c) {
    final discriminant = b * b - 4 * a * c;
    if (discriminant < 0) return [];
    if (discriminant == 0) return [-b / (2 * a)];
    final sqrtD = sqrt(discriminant);
    return [(-b + sqrtD) / (2 * a), (-b - sqrtD) / (2 * a)];
  }

  /// Newton-Raphson root finding
  static double newtonRaphson(
    double Function(double) f,
    double Function(double) df,
    double initial, {
    double tolerance = 1e-10,
    int maxIterations = 100,
  }) {
    double x = initial;
    for (int i = 0; i < maxIterations; i++) {
      final fx = f(x);
      if (fx.abs() < tolerance) return x;
      final dfx = df(x);
      if (dfx.abs() < tolerance) break;
      x = x - fx / dfx;
    }
    return x;
  }

  /// Numerical integration (Simpson's rule)
  static double integrate(
    double Function(double) f,
    double a,
    double b, {
    int intervals = 1000,
  }) {
    if (intervals % 2 != 0) intervals++;
    final h = (b - a) / intervals;
    double sum = f(a) + f(b);
    for (int i = 1; i < intervals; i++) {
      final x = a + i * h;
      sum += (i % 2 == 0) ? 2 * f(x) : 4 * f(x);
    }
    return sum * h / 3;
  }

  /// Discrete Fourier Transform (naive implementation for small N)
  static List<Complex> dft(List<double> samples) {
    final n = samples.length;
    final result = <Complex>[];
    for (int k = 0; k < n; k++) {
      double real = 0, imag = 0;
      for (int t = 0; t < n; t++) {
        final angle = -2 * pi * k * t / n;
        real += samples[t] * cos(angle);
        imag += samples[t] * sin(angle);
      }
      result.add(Complex(real, imag));
    }
    return result;
  }
}

/// Simple complex number representation.
class Complex {
  final double real;
  final double imag;
  const Complex(this.real, this.imag);

  double get magnitude => sqrt(real * real + imag * imag);
  double get phase => atan2(imag, real);

  Complex operator +(Complex other) => Complex(real + other.real, imag + other.imag);
  Complex operator -(Complex other) => Complex(real - other.real, imag - other.imag);
  Complex operator *(Complex other) => Complex(
    real * other.real - imag * other.imag,
    real * other.imag + imag * other.real,
  );
  Complex operator /(Complex other) {
    final denom = other.real * other.real + other.imag * other.imag;
    return Complex(
      (real * other.real + imag * other.imag) / denom,
      (imag * other.real - real * other.imag) / denom,
    );
  }

  @override
  String toString() => '${real.toStringAsFixed(3)}${imag >= 0 ? '+' : ''}${imag.toStringAsFixed(3)}j';
}
