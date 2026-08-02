import 'dart:math';
import 'package:flutter/material.dart';
import 'math_engine.dart';

/// Data point for graphing.
class GraphPoint {
  final double x;
  final double y;
  const GraphPoint(this.x, this.y);
}

/// Graph engine for generating plot data.
class GraphEngine {
  /// Generate points for a function over a range.
  static List<GraphPoint> generate(
    double Function(double) f,
    double start,
    double end, {
    int points = 500,
  }) {
    final result = <GraphPoint>[];
    final step = (end - start) / points;
    for (int i = 0; i <= points; i++) {
      final x = start + i * step;
      final y = f(x);
      if (!y.isNaN && !y.isInfinite) {
        result.add(GraphPoint(x, y));
      }
    }
    return result;
  }

  /// Bode magnitude plot data.
  static List<GraphPoint> bodeMagnitude(
    List<double> poles,
    List<double> zeros,
    double gain, {
    double fStart = 1,
    double fEnd = 1e6,
    int points = 500,
  }) {
    return generate((f) {
      double mag = gain;
      for (final p in poles) mag /= sqrt(1 + pow(f / p, 2));
      for (final z in zeros) mag *= sqrt(1 + pow(f / z, 2));
      return 20 * log(mag) / ln10;
    }, fStart, fEnd, points: points);
  }

  /// Bode phase plot data.
  static List<GraphPoint> bodePhase(
    List<double> poles,
    List<double> zeros, {
    double fStart = 1,
    double fEnd = 1e6,
    int points = 500,
  }) {
    return generate((f) {
      double phase = 0;
      for (final p in poles) phase -= atan(f / p) * 180 / pi;
      for (final z in zeros) phase += atan(f / z) * 180 / pi;
      return phase;
    }, fStart, fEnd, points: points);
  }

  /// Nyquist plot data.
  static List<GraphPoint> nyquist(
    Complex Function(double) tf, {
    double fStart = 0.01,
    double fEnd = 1e6,
    int points = 500,
  }) {
    return generate((f) {
      final h = tf(f);
      return h.real;
    }, fStart, fEnd, points: points);
  }

  /// Smith chart impedance data.
  static List<GraphPoint> smithChartReflection(
    double zLoad,
    double z0, {
    double fStart = 1e6,
    double fEnd = 1e9,
    int points = 200,
  }) {
    return generate((f) {
      final gamma = (zLoad - z0) / (zLoad + z0);
      return gamma.abs();
    }, fStart, fEnd, points: points);
  }

  /// SOA (Safe Operating Area) curve for MOSFET.
  static List<GraphPoint> soaCurve(
    double vdsMax,
    double idMax,
    double pdMax, {
    int points = 200,
  }) {
    final result = <GraphPoint>[];
    // Constant current region
    for (int i = 0; i <= points ~/ 3; i++) {
      final v = vdsMax * i / (points ~/ 3);
      result.add(GraphPoint(v, idMax));
    }
    // Power limit region: P = V * I
    for (int i = 0; i <= points ~/ 3; i++) {
      final v = vdsMax * (points ~/ 3 + i) / points;
      final iVal = pdMax / v;
      if (iVal <= idMax) result.add(GraphPoint(v, iVal));
    }
    // Voltage limit
    result.add(GraphPoint(vdsMax, 0));
    return result;
  }

  /// Thermal impedance curve.
  static List<GraphPoint> thermalCurve(
    double rthJunctionCase,
    double rthCaseAmbient, {
    double tStart = 0,
    double tEnd = 100,
    int points = 200,
  }) {
    return generate((t) {
      // Simplified thermal model
      return rthJunctionCase + rthCaseAmbient * (1 - exp(-t / 10));
    }, tStart, tEnd, points: points);
  }
}
